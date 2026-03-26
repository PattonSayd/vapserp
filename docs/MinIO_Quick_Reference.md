# MinIO Stock Images - Quick Reference

## Multi-Tenant File Structure
```
tenant/stocks/stock-uuid/unique-filename
```
Example: `hetzner/stocks/5e0ccd9f-af2e-4b35-93c4-56f810361490.jpg`

## Security
- **Private bucket** - No public access
- **JWT authentication** required
- **PRODUCT_DEFINITION_CARD** permission check
- **Pre-signed URLs** expire in 15 minutes
- **Tenant isolation** - Automatic from JWT token

## API Endpoints

### Upload Images
```http
POST /api/stock/images
Authorization: Bearer {JWT_TOKEN}

Parameters:
- files: MultipartFile[] (required)
- stockId: UUID (required)
- primaryIndex: integer (default: 0)
```

### Get Stock Images
```http
GET /api/stock/images/stock/{stockId}
Authorization: Bearer {JWT_TOKEN}
```

### Delete Image
```http
DELETE /api/stock/images/{imageId}
Authorization: Bearer {JWT_TOKEN}
```

### Set Primary Image
```http
PATCH /api/stock/images/{imageId}/set-primary
Authorization: Bearer {JWT_TOKEN}
```

## Configuration

### Environment Variables
```properties
MINIO_ENDPOINT=https://minio.vaps.uk
MINIO_ACCESS_KEY=minioadmin
MINIO_SECRET_KEY=minioadmin123
MINIO_BUCKET_NAME=images
```

### MinIO Console
- **URL**: https://minio-console.vaps.uk
- **Username**: minioadmin
- **Password**: minioadmin123

## Validations
- **Allowed types**: JPEG, PNG, WebP, GIF
- **Max file size**: 5MB
- **Bucket**: Auto-created on startup

## Troubleshooting
```bash 
docker-compose ps minio 
docker-compose logs minio 
curl https://minio.vaps.uk/minio/health/live
```
