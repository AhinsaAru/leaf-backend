-- Table Creation Script

-- Drop existing database and create new one
DROP DATABASE IF EXISTS leaf;
CREATE DATABASE leaf CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE leaf;

-- Disable foreign key checks during setup
SET FOREIGN_KEY_CHECKS = 0;

-- Create roles table
CREATE TABLE roles
(
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        ENUM ('admin', 'customer', 'farmer', 'delivery_agent') NOT NULL UNIQUE,
    description VARCHAR(255)                                           NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create users table
CREATE TABLE users
(
    id          INT AUTO_INCREMENT PRIMARY KEY,
    email       VARCHAR(255) UNIQUE NOT NULL,
    password    VARCHAR(255)        NOT NULL,
    role_id     INT                 NOT NULL,
    first_name  VARCHAR(100)        NOT NULL,
    last_name   VARCHAR(100)        NOT NULL,
    phone       VARCHAR(20)         NULL,
    address     TEXT                NULL,
    district_id INT                 NULL,
    email_verified BOOLEAN DEFAULT FALSE,
    email_verified_at TIMESTAMP NULL,
    status      ENUM ('active', 'inactive', 'banned') DEFAULT 'active',
    last_login  TIMESTAMP           NULL,
    created_at  TIMESTAMP                             DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP                             DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES roles (id) ON DELETE RESTRICT,
    FOREIGN KEY (district_id) REFERENCES districts (id) ON DELETE SET NULL
);


-- Create categories table
CREATE TABLE categories
(
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    description TEXT         NULL,
    parent_id   INT NULL,
    FOREIGN KEY (parent_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Create products table
CREATE TABLE products
(
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(200)   NOT NULL,
    name_json   JSON           NULL,
    description TEXT           NULL,
    description_json JSON      NULL,
    price       DECIMAL(10, 2) NOT NULL,
    discounted_price DECIMAL(10, 2) NULL,
    category_id INT            NOT NULL,
    farmer_id   INT            NULL,
    unit        VARCHAR(50) DEFAULT 'kg',
    amount_per_unit DECIMAL(10,2) DEFAULT 1,
    image_url   VARCHAR(500)   NULL,
    is_active   BOOLEAN     DEFAULT TRUE,
    is_featured BOOLEAN     DEFAULT FALSE,
    is_seasonal_deal BOOLEAN DEFAULT FALSE,
    is_flash_deal BOOLEAN DEFAULT FALSE,
    created_at  TIMESTAMP   DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP   DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE RESTRICT,
    FOREIGN KEY (farmer_id) REFERENCES users (id) ON DELETE SET NULL
);

-- Create farm_details table for additional farmer information
CREATE TABLE farm_details
(
    id                  INT AUTO_INCREMENT PRIMARY KEY,
    user_id             INT            NOT NULL,
    farm_name           VARCHAR(200)   NOT NULL,
    district_id         INT            NOT NULL,
    bank_account_number VARCHAR(50)    NULL,
    bank_name           VARCHAR(100)   NULL,
    is_verified         BOOLEAN   DEFAULT FALSE,
    verification_date   TIMESTAMP      NULL,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    FOREIGN KEY (district_id) REFERENCES districts (id) ON DELETE RESTRICT,
    UNIQUE KEY unique_farm_detail (user_id)
);

-- Create inventory table for simple stock tracking
CREATE TABLE inventory
(
    id                 INT AUTO_INCREMENT PRIMARY KEY,
    product_id         INT NOT NULL,
    farmer_id          INT NOT NULL,
    quantity_available INT NOT NULL DEFAULT 0,
    last_updated_by    INT NULL,
    adjustment_reason  TEXT NULL,
    created_at         TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP    DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE,
    FOREIGN KEY (farmer_id) REFERENCES users (id) ON DELETE CASCADE,
    FOREIGN KEY (last_updated_by) REFERENCES users (id) ON DELETE SET NULL,
    UNIQUE KEY unique_product_farmer (product_id, farmer_id)
);

-- Create localizations table for storing localized messages
CREATE TABLE localizations
(
    id         INT AUTO_INCREMENT PRIMARY KEY,
    lang       VARCHAR(10)  NOT NULL,
    `key`      VARCHAR(100) NOT NULL,
    `value`    TEXT         NOT NULL,
    UNIQUE KEY unique_lang_key (lang, `key`)
);

-- Create districts master table
CREATE TABLE districts
(
    id   INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Create delivery_fees table for 25 districts in Sri Lanka
CREATE TABLE delivery_fees
(
    id               INT AUTO_INCREMENT PRIMARY KEY,
    district_from_id INT            NOT NULL,
    district_to_id   INT            NOT NULL,
    fee              DECIMAL(10, 2) NOT NULL,
    UNIQUE KEY unique_from_to (district_from_id, district_to_id),
    FOREIGN KEY (district_from_id) REFERENCES districts (id) ON DELETE CASCADE,
    FOREIGN KEY (district_to_id) REFERENCES districts (id) ON DELETE CASCADE
);


-- Create orders table
CREATE TABLE orders
(
    id              INT AUTO_INCREMENT PRIMARY KEY,
    customer_id     INT NOT NULL,
    delivery_agent_id INT NULL,
    delivery_address TEXT NULL,
    district_id     INT NULL,
    total_amount    DECIMAL(10,2) NOT NULL,
    status          ENUM('pending','ready_for_pickup','assigned','picked_up','in_transit','delivered','cancelled','partial_delivery') DEFAULT 'pending',
    payment_status  ENUM('pending','paid','failed') DEFAULT 'pending',
    payment_intent_id VARCHAR(255) NULL,
    payment_gateway_type ENUM('stripe', 'paypal', 'razorpay') DEFAULT 'stripe' COMMENT 'Payment gateway used',
    payment_gateway_charge_id VARCHAR(255) NULL COMMENT 'Payment gateway charge/transaction ID',
    payment_fees DECIMAL(10,2) DEFAULT 0.00 COMMENT 'Payment processing fees',
    currency_code VARCHAR(3) DEFAULT 'USD' COMMENT 'Currency code (USD, LKR, etc)',
    refund_id VARCHAR(255) NULL COMMENT 'Stripe refund ID',
    refund_status ENUM('pending', 'processed', 'failed', 'cancelled') NULL COMMENT 'Status of the refund',
    refund_amount DECIMAL(10,2) NULL COMMENT 'Amount refunded',
    cancelled_at TIMESTAMP NULL COMMENT 'When the order was cancelled',
    cancellation_reason TEXT NULL COMMENT 'Reason for cancellation',
    placed_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (delivery_agent_id) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (district_id) REFERENCES districts(id) ON DELETE SET NULL
);

-- Create order_items table
CREATE TABLE order_items
(
    id          INT AUTO_INCREMENT PRIMARY KEY,
    order_id    INT NOT NULL,
    product_id  INT NOT NULL,
    farmer_id   INT NOT NULL,
    quantity    INT NOT NULL,
    unit_price  DECIMAL(10,2) NOT NULL COMMENT 'Price per unit at time of order (for reference)',
    original_price DECIMAL(10,2) NOT NULL COMMENT 'Original product price at time of order',
    discounted_price DECIMAL(10,2) NULL COMMENT 'Discounted price if applicable',
    effective_price DECIMAL(10,2) NOT NULL COMMENT 'Actual price used (discounted or original)',
    total_price DECIMAL(10,2) NOT NULL COMMENT 'Total price for this line item (effective_price * quantity)',
    item_status ENUM('pending','confirmed','preparing','ready','picked_up','delivered','cancelled_by_farmer','cancelled_by_customer','cancelled_by_system') DEFAULT 'pending',
    cancelled_at TIMESTAMP NULL COMMENT 'When this specific item was cancelled',
    cancellation_reason TEXT NULL COMMENT 'Reason for cancelling this specific item',
    cancelled_by INT NULL COMMENT 'User ID who cancelled this item',
    refund_amount DECIMAL(10,2) NULL COMMENT 'Amount refunded for this specific item',
    refund_status ENUM('pending', 'processed', 'failed') NULL,
    refund_processed_at TIMESTAMP NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (farmer_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (cancelled_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Review table for product reviews
CREATE TABLE IF NOT EXISTS reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_item_id INT NOT NULL,
    product_id INT NOT NULL,
    user_id INT NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    comment TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_item_id) REFERENCES order_items(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);


-- Order Status History Table
CREATE TABLE order_status_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    status ENUM('pending', 'ready_for_pickup', 'assigned', 'picked_up', 'in_transit', 'delivered', 'cancelled', 'partial_delivery') NOT NULL,
    previous_status ENUM('pending', 'ready_for_pickup', 'assigned', 'picked_up', 'in_transit', 'delivered', 'cancelled', 'partial_delivery') NULL,
    changed_by INT NULL COMMENT 'User ID who made the change',
    notes TEXT NULL COMMENT 'Additional notes about the status change',
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (changed_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Notifications Table
CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    type VARCHAR(50) NOT NULL,
    message TEXT NOT NULL,
    is_read TINYINT(1) NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Promotions Table
CREATE TABLE promotions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255) DEFAULT NULL,
    discount_type ENUM('percentage','fixed') NOT NULL,
    value DECIMAL(10,2) NOT NULL,
    min_order_value DECIMAL(10,2) DEFAULT NULL,
    valid_from DATETIME NOT NULL,
    valid_to DATETIME NOT NULL,
    usage_limit INT DEFAULT NULL
);

-- Order Promotions Table
CREATE TABLE order_promotions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    promotion_id INT NOT NULL,
    applied_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (promotion_id) REFERENCES promotions(id) ON DELETE CASCADE
);


CREATE TABLE payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  user_id INT NULL, -- payer (customer)
  amount DECIMAL(10,2) NOT NULL,
  currency VARCHAR(10) DEFAULT 'LKR',
  payment_method VARCHAR(50),     -- e.g. 'card','paypal','wallet'
  provider VARCHAR(50),           -- e.g. 'stripe','payhere'
  transaction_id VARCHAR(255),    -- provider txn id
  status ENUM('pending','authorized','captured','failed','refunded','cancelled') DEFAULT 'pending',
  provider_response JSON NULL,    -- raw/provider metadata (avoid sensitive card data)
  fees DECIMAL(10,2) DEFAULT 0,   -- provider fees if you track
  captured_at DATETIME NULL,
  refunded_amount DECIMAL(10,2) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Create detailed refund tracking table
CREATE TABLE refund_transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    refund_type ENUM('full_refund', 'early_cancellation', 'late_cancellation') NOT NULL,
    original_amount DECIMAL(10,2) NOT NULL COMMENT 'Original order amount',
    service_charge DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Platform service charge (5%)',
    farmer_allocation DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Amount allocated to farmers (30% for late cancellation)',
    customer_refund_amount DECIMAL(10,2) NOT NULL COMMENT 'Final amount refunded to customer',
    hours_elapsed DECIMAL(5,2) NOT NULL COMMENT 'Hours between order placement and cancellation',
    gateway_refund_id VARCHAR(255) NULL COMMENT 'Payment gateway refund ID',
    gateway_refund_status ENUM('pending', 'processing', 'succeeded', 'failed', 'cancelled') DEFAULT 'pending',
    processed_at TIMESTAMP NULL COMMENT 'When refund was processed',
    processed_by INT NULL COMMENT 'User who processed the refund',
    failure_reason TEXT NULL COMMENT 'Reason if refund failed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (processed_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Create farmer payouts table for late cancellation compensation
CREATE TABLE farmer_payouts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    refund_transaction_id INT NOT NULL,
    farmer_id INT NOT NULL,
    order_amount DECIMAL(10,2) NOT NULL COMMENT 'Farmer portion of original order',
    payout_amount DECIMAL(10,2) NOT NULL COMMENT 'Compensation amount for late cancellation',
    payout_status ENUM('pending', 'processing', 'completed', 'failed') DEFAULT 'pending',
    payout_method ENUM('bank_transfer', 'digital_wallet', 'platform_credit') DEFAULT 'platform_credit',
    payout_reference VARCHAR(255) NULL COMMENT 'External payout reference/transaction ID',
    scheduled_at TIMESTAMP NULL COMMENT 'When payout is scheduled',
    completed_at TIMESTAMP NULL COMMENT 'When payout was completed',
    failure_reason TEXT NULL COMMENT 'Reason if payout failed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (refund_transaction_id) REFERENCES refund_transactions(id) ON DELETE CASCADE,
    FOREIGN KEY (farmer_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Create payment gateway logs for audit trail
CREATE TABLE payment_gateway_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NULL,
    refund_transaction_id INT NULL,
    action_type ENUM('payment_intent', 'payment_confirm', 'refund_create', 'refund_update', 'webhook') NOT NULL,
    gateway_type ENUM('stripe', 'paypal', 'razorpay') NOT NULL,
    gateway_transaction_id VARCHAR(255) NOT NULL,
    request_data JSON NULL COMMENT 'Request payload sent to gateway',
    response_data JSON NULL COMMENT 'Response received from gateway',
    http_status_code INT NULL,
    success BOOLEAN NOT NULL DEFAULT FALSE,
    error_message TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE SET NULL,
    FOREIGN KEY (refund_transaction_id) REFERENCES refund_transactions(id) ON DELETE SET NULL
);

-- Create password reset tokens table
CREATE TABLE password_reset_tokens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    token VARCHAR(255) NOT NULL UNIQUE,
    expires_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    used_at TIMESTAMP NULL,
    INDEX idx_email (email),
    INDEX idx_token (token),
    INDEX idx_expires_at (expires_at)
);

-- Create email verification tokens table
CREATE TABLE email_verification_tokens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    email VARCHAR(255) NOT NULL,
    token VARCHAR(255) NOT NULL UNIQUE,
    expires_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    used_at TIMESTAMP NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_email (email),
    INDEX idx_token (token),
    INDEX idx_expires_at (expires_at)
);

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Create indexes for better performance
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_farmer ON products (farmer_id);
CREATE INDEX idx_products_active ON products (is_active);
CREATE INDEX idx_products_featured ON products (is_featured);
CREATE INDEX idx_users_email ON users (email);
CREATE INDEX idx_users_status ON users (status);
-- (removed refresh_tokens table and its indexes)
CREATE INDEX idx_farm_details_user ON farm_details (user_id);
CREATE INDEX idx_inventory_product ON inventory (product_id);
CREATE INDEX idx_inventory_farmer ON inventory (farmer_id);
CREATE INDEX idx_orders_payment_intent_id ON orders (payment_intent_id);
CREATE INDEX idx_orders_payment_gateway_charge_id ON orders(payment_gateway_charge_id);
CREATE INDEX idx_orders_currency_code ON orders(currency_code);
CREATE INDEX idx_orders_refund_id ON orders(refund_id);
CREATE INDEX idx_orders_refund_status ON orders(refund_status);
CREATE INDEX idx_orders_cancelled_at ON orders(cancelled_at);
CREATE INDEX idx_order_status_history_order_id ON order_status_history(order_id);
CREATE INDEX idx_order_status_history_status ON order_status_history(status);
CREATE INDEX idx_order_status_history_changed_at ON order_status_history(changed_at);
CREATE INDEX idx_refund_transactions_order_id ON refund_transactions(order_id);
CREATE INDEX idx_refund_transactions_type ON refund_transactions(refund_type);
CREATE INDEX idx_refund_transactions_gateway_status ON refund_transactions(gateway_refund_status);
CREATE INDEX idx_farmer_payouts_farmer_id ON farmer_payouts(farmer_id);
CREATE INDEX idx_farmer_payouts_status ON farmer_payouts(payout_status);
CREATE INDEX idx_payment_gateway_logs_order_id ON payment_gateway_logs(order_id);
CREATE INDEX idx_payment_gateway_logs_transaction_id ON payment_gateway_logs(gateway_transaction_id);
CREATE INDEX idx_payment_gateway_logs_action_type ON payment_gateway_logs(action_type);

-- Indexes for item-level cancellation functionality
CREATE INDEX idx_order_items_status ON order_items(item_status);
CREATE INDEX idx_order_items_farmer_status ON order_items(farmer_id, item_status);
CREATE INDEX idx_order_items_cancelled_at ON order_items(cancelled_at);
CREATE INDEX idx_order_items_cancelled_by ON order_items(cancelled_by);
CREATE INDEX idx_order_items_refund_status ON order_items(refund_status);
