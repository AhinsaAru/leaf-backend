<?php

// Disable HTML error output and ensure JSON responses
ini_set('display_errors', 0);
ini_set('log_errors', 1);
ini_set('error_log', __DIR__ . '/php-error.log');
error_reporting(E_ALL);

// Set timezone
date_default_timezone_set('UTC');

// Error handler for JSON responses
function handleError($errno, $errstr, $errfile, $errline) {
    http_response_code(500);
    header('Content-Type: application/json');
    echo json_encode([
        'success' => false,
        'message' => $errstr,
        'error' => [
            'file' => $errfile,
            'line' => $errline
        ]
    ]);
    exit;
}

// Exception handler for JSON responses
function handleException($exception) {
    http_response_code(500);
    header('Content-Type: application/json');
    echo json_encode([
        'success' => false,
        'message' => $exception->getMessage(),
        'error' => [
            'file' => $exception->getFile(),
            'line' => $exception->getLine()
        ]
    ]);
    exit;
}

// Set error handlers
set_error_handler('handleError');
set_exception_handler('handleException');

// Load environment variables
function loadEnv() {
    $envPath = __DIR__ . '/.env';
    if (!file_exists($envPath)) {
        return;
    }

    $lines = file($envPath, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    foreach ($lines as $line) {
        if (strpos(trim($line), '#') === 0) {
            continue;
        }

        if (strpos($line, '=') !== false) {
            list($name, $value) = explode('=', $line, 2);
            $_ENV[trim($name)] = trim($value);
        }
    }
}

// Simple autoloader
function autoload($className) {
    $file = __DIR__ . '/src/' . str_replace('\\', '/', $className) . '.php';
    if (file_exists($file)) {
        require_once $file;
    } else {
        throw new Exception("Class file not found: $file");
    }
}

// Handle CORS
function handleCors() {
    $origin = $_SERVER['HTTP_ORIGIN'] ?? '';
    $allowedOrigins = [
        'http://localhost:3000',
        'http://localhost:3001',
        'http://localhost',
        'http://localhost:5173', // Vite dev server default port
        'http://localhost:5174', // Vite dev server alternate port
        'http://localhost:5175', // Vite dev server alternate port
        'http://localhost:5176', // Vite dev server alternate port
        'http://localhost:4173', // Vite preview port
        'http://localhost:8080', // Common dev server port
        'http://127.0.0.1:5173', // IPv4 localhost
        'http://127.0.0.1:5174', // IPv4 localhost
        'http://127.0.0.1:5175', // IPv4 localhost
        'http://127.0.0.1:5176', // IPv4 localhost
    ];

    if (in_array($origin, $allowedOrigins)) {
        header("Access-Control-Allow-Origin: $origin");
    } else {
        // For development, log unallowed origins to help debug
        error_log("CORS: Origin not allowed: " . $origin);
        // Still allow for development - remove this in production
        if (strpos($origin, 'localhost') !== false || strpos($origin, '127.0.0.1') !== false) {
            header("Access-Control-Allow-Origin: $origin");
        }
    }

    header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
    header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With, X-Locale-Language');
    header('Access-Control-Allow-Credentials: true');

    if (isset($_SERVER['REQUEST_METHOD']) && $_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
        http_response_code(200);
        exit;
    }
}

// Simple routing function with path parameter support
function route($method, $path, $handler) {
    $requestMethod = $_SERVER['REQUEST_METHOD'];
    $requestPath = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

    // Convert route pattern to regex for parameter matching
    $pattern = preg_replace('/\{([^}]+)\}/', '([^/]+)', $path);
    $pattern = '#^' . $pattern . '$#';

    if ($requestMethod === $method && preg_match($pattern, $requestPath, $matches)) {
        try {
            // Extract parameter names from the original path
            preg_match_all('/\{([^}]+)\}/', $path, $paramNames);

            // Map parameter values to names
            $params = [];
            for ($i = 1; $i < count($matches); $i++) {
                if (isset($paramNames[1][$i - 1])) {
                    $params[$paramNames[1][$i - 1]] = $matches[$i];
                }
            }

            // Add parameters to $_GET for backward compatibility
            $_GET = array_merge($_GET, $params);

            // Always parse JSON body if present
            $body = null;
            if (in_array($method, ['POST', 'PUT', 'PATCH'])) {
                $raw = file_get_contents('php://input');
                $body = json_decode($raw, true);
            }

            // If handler is array (controller method), pass params and body
            if (is_array($handler) && count($handler) === 2) {
                $controller = $handler[0];
                $methodName = $handler[1];
                $ref = new ReflectionMethod($controller, $methodName);
                $args = [];
                foreach ($ref->getParameters() as $param) {
                    if ($param->getName() === 'data' || $param->getName() === 'body') {
                        $args[] = $body;
                    } else {
                        $args[] = $params[$param->getName()] ?? null;
                    }
                }
                $result = $ref->invokeArgs($controller, $args);
                if ($result !== null) {
                    jsonResponse(['success' => true, 'data' => $result]);
                }
            } else {
                // For closures or other callables
                call_user_func($handler, $params, $body);
            }
        } catch (Exception $e) {
            handleException($e);
        }
        exit;
    }
}

// Response helper function
function jsonResponse($data, $statusCode = 200) {
    http_response_code($statusCode);
    header('Content-Type: application/json');
    echo json_encode($data);
    exit;
}

// Initialize
try {
    loadEnv();
    spl_autoload_register('autoload');
    handleCors();

    // Include required files - check if they exist first
    $requiredFiles = [
        __DIR__ . '/src/Models/Database.php',
        __DIR__ . '/src/Models/User.php',
        __DIR__ . '/src/Controllers/AuthController.php',
        __DIR__ . '/src/Controllers/ProductController.php',
        __DIR__ . '/src/Controllers/ProfileController.php',
        __DIR__ . '/src/Controllers/FarmerController.php',
        __DIR__ . '/src/Controllers/OrderController.php',
        __DIR__ . '/src/Controllers/AdminController.php',
        __DIR__ . '/src/Controllers/DeliveryFeesController.php',
        __DIR__ . '/src/Models/Order.php',
    ];

    foreach ($requiredFiles as $file) {
        if (!file_exists($file)) {
            throw new Exception("Required file not found: $file");
        }
        require_once $file;
    }

    // Initialize controllers
    $authController = new Controllers\AuthController();
    $productController = new Controllers\ProductController();
    $profileController = new Controllers\ProfileController();
    $farmerController = new Controllers\FarmerController();
    $orderController = new Controllers\OrderController();
    $localizationController = new Controllers\LocalizationController();
    $metadataController = new Controllers\MetadataController();
    $reviewController = new Controllers\ReviewController();
    $deliveryAgentController = new Controllers\DeliveryAgentController();
    $adminController = new Controllers\AdminController();
    $paymentController = new Controllers\PaymentController();
    $deliveryFeesController = new Controllers\DeliveryFeesController();
    $emailVerificationController = new Controllers\EmailVerificationController();
    $passwordResetController = new Controllers\PasswordResetController();

// Order routes
route('POST', '/api/orders', [$orderController, 'createOrder']);
route('GET', '/api/orders/{id}', [$orderController, 'getOrder']);
route('GET', '/api/orders', [$orderController, 'listOrders']);
route('POST', '/api/orders/create-with-payment', [$orderController, 'createOrderWithPayment']);

// Payment routes
route('POST', '/api/payments/create-intent', [$paymentController, 'createPaymentIntent']);
route('POST', '/api/payments/verify', [$paymentController, 'verifyPayment']);
route('POST', '/api/payments/webhook', [$paymentController, 'handleWebhook']);

// Farmer payout routes
route('GET', '/api/farmer/payments/my-payouts', [$paymentController, 'getMyPayouts']);
route('GET', '/api/farmer/payments/stats', [$paymentController, 'getFarmerPayoutStats']);

} catch (Exception $e) {
    handleException($e);
}

// Routes
route('GET', '/api/health', function() {
    jsonResponse([
        'success' => true,
        'message' => 'API is healthy',
        'data' => [
            'status' => 'healthy',
            'timestamp' => date('Y-m-d H:i:s'),
            'version' => '1.0.0'
        ]
    ]);
});

// Auth routes
route('POST', '/api/auth/register', [$authController, 'register']);
route('POST', '/api/auth/login', [$authController, 'login']);
route('POST', '/api/auth/refresh', [$authController, 'refreshToken']);
route('POST', '/api/auth/logout', [$authController, 'logout']);

// Product routes
route('GET', '/api/products', [$productController, 'listProducts']);
route('GET', '/api/products/categories', [$productController, 'getCategories']);

// Farmer store routes (public)
route('GET', '/api/farmers/{farmer_id}/store', [$productController, 'getFarmerProducts']);

// Profile routes
route('GET', '/api/profile', [$profileController, 'getProfile']);
route('PUT', '/api/profile', [$profileController, 'updateProfile']);
route('POST', '/api/profile/change-password', [$profileController, 'changePassword']);
route('DELETE', '/api/profile', [$profileController, 'deleteProfile']);

// Farmer routes (updated for farm detail)
route('GET', '/api/farmer/{farmer_id}/detail', [$farmerController, 'getDetail']);
route('POST', '/api/farmer/{farmer_id}/detail', [$farmerController, 'createDetail']);
route('PUT', '/api/farmer/{farmer_id}/detail', [$farmerController, 'updateDetail']);
route('GET', '/api/farmer/{farmer_id}/products', [$farmerController, 'getMyProducts']);
route('POST', '/api/farmer/{farmer_id}/products', [$farmerController, 'addProduct']);
route('POST', '/api/farmer/{farmer_id}/products/{product_id}', [$farmerController, 'updateProduct']);
route('DELETE', '/api/farmer/{farmer_id}/products/{product_id}', [$farmerController, 'deleteProduct']);
route('GET', '/api/farmer/{farmer_id}/inventory', [$farmerController, 'getInventory']);
route('PUT', '/api/farmer/{farmer_id}/inventory/{product_id}', [$farmerController, 'updateInventory']);
route('PUT', '/api/farmer/{farmer_id}/inventory/bulk', [$farmerController, 'bulkUpdateInventory']);
route('GET', '/api/farmer/{farmer_id}/inventory/low-stock', [$farmerController, 'getLowStockItems']);
route('GET', '/api/farmer/{farmer_id}/stats', [$farmerController, 'getStats']);
// Farmer orders route
route('GET', '/api/farmer/{farmer_id}/orders', [$farmerController, 'getOrders']);

// Farmer order item management routes
route('PUT', '/api/farmer/order-items/{item_id}/cancel', [$orderController, 'cancelOrderItem']);
route('PUT', '/api/farmer/order-items/{item_id}/status', [$orderController, 'updateOrderItemStatus']);

// Localization routes
route('GET', '/api/localization', [$localizationController, 'getMessages']);
route('GET', '/api/localization/message', [$localizationController, 'getMessage']);
route('POST', '/api/localization/message', [$localizationController, 'createMessage']);
route('PUT', '/api/localization/message', [$localizationController, 'updateMessage']);
route('DELETE', '/api/localization/message', [$localizationController, 'deleteMessage']);
route('GET', '/api/localization/messages', [$localizationController, 'listAllMessages']);

// Metadata routes
route('GET', '/api/metadata/districts', [$metadataController, 'getDistricts']);

// Order routes
route('GET', '/api/orders/{id}', [$orderController, 'getOrder']);
route('GET', '/api/orders', [$orderController, 'listOrders']);
route('POST', '/api/orders', [$orderController, 'createOrder']);
route('PUT', '/api/orders/{id}/status', [$orderController, 'updateOrderStatus']);
route('PUT', '/api/orders/{id}/cancel-by-customer', [$orderController, 'cancelOrderByCustomer']);
route('POST', '/orders/create-with-payment', [$orderController, 'createOrderWithPayment']);

// Review routes
route('GET', '/api/products/{product_id}/reviews', [$reviewController, 'getByProduct']);
route('GET', '/api/users/{user_id}/reviews', [$reviewController, 'getByUser']);
route('GET', '/api/orders/{order_id}/reviews', [$reviewController, 'getByOrderId']);
route('POST', '/api/products/{product_id}/reviews', [$reviewController, 'create']);
route('PUT', '/api/reviews/{id}', [$reviewController, 'update']);
route('DELETE', '/api/reviews/{id}', [$reviewController, 'delete']);
// Product rating summary route (moved to controller)
route('GET', '/api/products/{product_id}/rating-summary', [$reviewController, 'getProductRatingSummary']);

// Admin routes
route('GET', '/api/admin/orders', [$orderController, 'getAllOrders']);
route('GET', '/api/admin/orders/stats', [$orderController, 'getOrderStats']);
route('GET', '/api/admin/orders/{id}/timeline', [$orderController, 'getOrderTimeline']);
route('PUT', '/api/admin/orders/{id}/assign', [$orderController, 'assignDeliveryAgent']);
route('PUT', '/api/admin/orders/{id}/unassign', [$orderController, 'unassignDeliveryAgent']);
route('PUT', '/api/admin/orders/{id}/transfer', [$orderController, 'transferDeliveryAgent']);
route('PUT', '/api/admin/orders/{id}/cancel', [$orderController, 'cancelOrder']);

// Auto-cancellation routes (admin or system)
route('POST', '/api/admin/orders/auto-cancel-expired', [$orderController, 'autoCancelExpiredOrders']);
route('GET', '/api/admin/orders/expired', [$orderController, 'getExpiredOrders']);
route('GET', '/api/admin/delivery-agents', [$authController, 'getDeliveryAgents']);
route('GET', '/api/admin/users', [$adminController, 'getAllUsers']);
route('GET', '/api/admin/users/{id}', [$adminController, 'getUserById']);
route('POST', '/api/admin/users', [$adminController, 'createUser']);
route('PUT', '/api/admin/users/{id}', [$adminController, 'updateUser']);
route('DELETE', '/api/admin/users/{id}', [$adminController, 'deleteUser']);
route('GET', '/api/admin/users/stats', [$adminController, 'getUserStats']);

// Delivery Fees routes
route('GET', '/api/delivery-fees', [$deliveryFeesController, 'getDeliveryFees']);
route('GET', '/api/delivery-fees/matrix', [$deliveryFeesController, 'getDeliveryFeesMatrix']);
route('PUT', '/api/delivery-fees/bulk', [$deliveryFeesController, 'bulkUpdateDeliveryFees']);
route('PUT', '/api/delivery-fees/by-districts', [$deliveryFeesController, 'updateDeliveryFeeByDistricts']);
route('PUT', '/api/delivery-fees/{id}', [$deliveryFeesController, 'updateDeliveryFee']);
route('GET', '/api/districts', [$deliveryFeesController, 'getDistricts']);

// Delivery Agent routes
route('GET', '/api/delivery-agent/orders', [$deliveryAgentController, 'getOrders']);
route('PUT', '/api/delivery-agent/orders/{id}/status', [$deliveryAgentController, 'updateOrderStatus']);
route('GET', '/api/delivery-agent/stats', [$deliveryAgentController, 'getStats']);

// Email Verification routes
route('POST', '/api/auth/send-verification', [$emailVerificationController, 'sendVerification']);
route('GET', '/api/auth/verify-email', [$emailVerificationController, 'verifyEmail']);
route('GET', '/api/auth/verification-status', [$emailVerificationController, 'getVerificationStatus']);
route('POST', '/api/auth/resend-verification', [$emailVerificationController, 'resendVerification']);

// Password Reset routes
route('POST', '/api/auth/forgot-password', [$passwordResetController, 'sendResetEmail']);
route('GET', '/api/auth/verify-reset-token', [$passwordResetController, 'verifyResetToken']);
route('POST', '/api/auth/reset-password', [$passwordResetController, 'resetPassword']);

// Default 404 response
jsonResponse([
    'success' => false,
    'message' => 'Endpoint not found'
], 404);
