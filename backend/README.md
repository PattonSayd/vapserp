# VASP Backend

A multi-tenant Spring Boot application with JWT authentication, Flyway migrations, and PostgreSQL database support.

## 🔐 Default Credentials

### Super Admin (Global Access)
- **Username**: `root`
- **Password**: `admin123`
- **Endpoint**: `POST /api/super-admin/login`

### Tenant Admin (Hetzner Tenant)
- **Username**: `admin`
- **Password**: `password`
- **Tenant**: `hetzner`
- **Endpoint**: `POST /api/auth/login` (with tenant context)

### Tenant User (Hetzner Tenant)
- **Username**: `depouser`
- **Password**: `depouser`
- **Tenant**: `hetzner`
- **Endpoint**: `POST /api/auth/login` (with tenant context)



## 🏗️ Architecture

This backend application is built with a **multi-tenant architecture** where each tenant has its own database schema, ensuring complete data isolation between different organizations or clients.

### Key Features

- **Multi-Tenant Architecture**: Schema-based tenant isolation
- **JWT Authentication**: Secure token-based authentication
- **Flyway Migrations**: Database schema versioning and migration management
- **PostgreSQL**: Primary database with schema-per-tenant approach
- **Spring Boot**: Modern Java framework with auto-configuration
- **RESTful APIs**: Clean REST endpoints with proper HTTP status codes

## 🗄️ Multi-Tenant Database Structure

### Schema Organization

```
PostgreSQL Database
├── public (default schema)
│   ├── tenants table
│   └── flyway_schema_history
├── hetzner_schema (tenant schema)
│   ├── users
│   ├── field_permissions
│   ├── doc_permissions
│   └── flyway_schema_history_tenant
└── [other_tenant]_schema
    ├── users
    ├── field_permissions
    ├── doc_permissions
    └── flyway_schema_history_tenant
```

### How Multi-Tenancy Works

1. **Tenant Context**: Each request carries tenant information via `TenantContext`
2. **Connection Provider**: `TenantConnectionProvider` manages database connections per tenant
3. **Schema Switching**: Hibernate automatically switches to the correct schema based on tenant context
4. **Migration Management**: Each tenant schema has its own migration history

## 🚀 Getting Started

### Prerequisites

- Java 17 or higher
- PostgreSQL 12+
- Gradle 7+

### Environment Variables

Create a `.env` file or set the following environment variables:

```bash
# Database Configuration
DB_HOST=localhost
DB_PORT=5432
DB_NAME=vasp_db
DB_USERNAME=your_username
DB_PASSWORD=your_password

# JWT Configuration
JWT_SECRET=your-256-bit-secret-key
JWT_EXPIRATION=86400000

# Application Configuration
SPRING_PROFILES_ACTIVE=development
```

### Database Setup

1. **Create PostgreSQL Database**:
   ```sql
   CREATE DATABASE vasp_db;
   ```

2. **Run the Application**: The application will automatically:
   - Create the `public` schema tables
   - Set up Flyway for the main schema
   - Prepare for tenant schema creation

### Running the Application

```bash
# Using Gradle
./gradlew bootRun

# Or build and run JAR
./gradlew build
java -jar build/libs/backend-*.jar
```

The application will start on `http://localhost:8080`

## Authentication

Login to get JWT token:

```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username": "admin", "password": "admin123"}'
```

Use the token in requests:

```bash
curl -X GET http://localhost:8080/api/users \
  -H "Authorization: Bearer your-jwt-token"
```

## API Endpoints

- `POST /api/auth/login` - Login
- `GET /api/admin/initialize-data` - Initialize tenant (no auth required)
- `GET /api/users` - List users
- `POST /api/users` - Create user

## Multi-Tenant Structure

Each tenant gets its own PostgreSQL schema:
- `public` - Main schema with tenants table
- `hetzner` - Tenant schema with users, permissions
- `[tenant_name]` - Other tenant schemas

## Development

Swagger UI: `http://localhost:8080/swagger-ui.html`