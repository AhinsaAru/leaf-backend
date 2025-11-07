# Marketplace API - Pure PHP

A complete authentication and role-based access control API for a farmer-to-customer marketplace application, built with pure PHP (no external libraries) for XAMPP.

## Features

- **JWT Authentication** (Pure PHP implementation)
- **Role-Based Access Control** (Admin, Customer, Farmer, Delivery Agent)
- **Refresh Token Support**
- **CORS Handling**
- **RESTful API Design**
- **Password Hashing**
- **Input Validation**

## Quick Setup for XAMPP

### 1. Setup Database
1. Open phpMyAdmin (http://localhost/phpmyadmin)
2. Import the `setup.sql` file to create the database and sample users
3. Or manually run the SQL queries from `setup.sql`

### 2. Configure Environment
- The `.env` file is already configured for default XAMPP settings
- Default database: `marketplace_db`
- Default user: `root` with no password

### 3. Start XAMPP
1. Start Apache and MySQL services
2. Place the project in `xampp/htdocs/leaf-backend`
3. Access API at: `http://localhost/leaf-backend/public/api`

### 4. Test the API
Open `test.html` in your browser to test all endpoints interactively.

## API Endpoints

### Authentication Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register` | Register new user | No |
| POST | `/api/auth/login` | User login | No |
| POST | `/api/auth/refresh` | Refresh access token | No |
| POST | `/api/auth/logout` | User logout | No |
| GET | `/api/auth/profile` | Get user profile | Yes |

### Test Endpoints (Role-based)

| Method | Endpoint | Description | Required Role |
|--------|----------|-------------|---------------|
| GET | `/api/admin/test` | Admin test endpoint | Admin |
| GET | `/api/farmer/test` | Farmer test endpoint | Farmer |
| GET | `/api/customer/test` | Customer test endpoint | Customer |
| GET | `/api/delivery/test` | Delivery agent test | Delivery Agent |

### Health Check

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/health` | API health status |

## Sample Users (Password: "password")

- **Admin**: admin@marketplace.com
- **Farmer**: farmer@test.com  
- **Customer**: customer@test.com
- **Delivery**: delivery@test.com

## Authentication Flow

### 1. Register/Login
```json
POST /api/auth/login
{
  "email": "customer@test.com",
  "password": "password"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": { ... },
    "access_token": "eyJ0eXAiOiJKV1Q...",
    "refresh_token": "eyJ0eXAiOiJKV1Q...",
    "permissions": ["browse_products", "place_orders", ...]
  }
}
```

### 2. Make Authenticated Requests
Include the access token in the Authorization header:
```
Authorization: Bearer eyJ0eXAiOiJKV1Q...
```

### 3. Refresh Token When Expired
```json
POST /api/auth/refresh
{
  "refresh_token": "eyJ0eXAiOiJKV1Q..."
}
```

## Role Permissions

### Admin
- manage_users, manage_products, manage_orders, view_analytics, manage_categories

### Farmer  
- manage_own_products, view_own_orders, update_order_status, manage_profile

### Customer
- browse_products, place_orders, view_own_orders, manage_profile, write_reviews

### Delivery Agent
- view_assigned_orders, update_delivery_status, manage_profile

## Project Structure

```
leaf-backend/
├── public/
│   ├── index.php          # Main entry point
│   └── .htaccess          # URL rewriting
├── src/
│   ├── Controllers/
│   │   └── AuthController.php
│   ├── Middleware/
│   │   └── AuthMiddleware.php
│   ├── Models/
│   │   └── User.php
│   ├── Services/
│   │   ├── DatabaseService.php
│   │   └── JWTService.php
│   └── Utils/
│       ├── JWT.php        # Pure PHP JWT implementation
│       └── ResponseHelper.php
├── config/
│   ├── database.php
│   ├── jwt.php
│   └── cors.php
├── .env                   # Environment configuration
├── setup.sql             # Database setup
└── test.html             # API testing interface
```

## Security Features

- **Password Hashing**: Using PHP's `password_hash()` with bcrypt
- **JWT Tokens**: Secure token-based authentication
- **CORS Protection**: Configurable cross-origin resource sharing
- **Input Validation**: Server-side validation for all inputs
- **SQL Injection Protection**: Using prepared statements
- **XSS Protection**: JSON responses with proper headers

## Error Handling

The API returns consistent JSON responses:

```json
{
  "success": false,
  "message": "Error description",
  "errors": ["Detailed error messages"]
}
```

## HTTP Status Codes

- `200` - Success
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `422` - Validation Error
- `500` - Server Error

## Next Steps

1. **Add More Controllers**: Create ProductController, OrderController, etc.
2. **Add More Models**: Product, Order, Category models
3. **Implement File Upload**: For product images
4. **Add Email Verification**: For user registration
5. **Add Password Reset**: For forgotten passwords
6. **Add Pagination**: For large data sets
7. **Add Search/Filtering**: For products and orders
8. **Add Logging**: For debugging and monitoring

## Testing with React Frontend

To connect with a React frontend:

1. Install axios in your React project
2. Create an API service file
3. Use the provided token authentication flow
4. Handle token refresh automatically

Example React API service:
```javascript
const API_BASE = 'http://localhost/leaf-backend/public/api';

const api = axios.create({
  baseURL: API_BASE,
  headers: {
    'Content-Type': 'application/json'
  }
});

// Add token to requests
api.interceptors.request.use(config => {
  const token = localStorage.getItem('access_token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});
```

## Troubleshooting

### Common Issues:

1. **CORS Errors**: Update `CORS_ALLOWED_ORIGINS` in `.env`
2. **Database Connection**: Check MySQL service and credentials
3. **404 Errors**: Ensure `.htaccess` is working and mod_rewrite is enabled
4. **Permission Errors**: Check file permissions in XAMPP

Your pure PHP API is now ready for XAMPP! 🚀
