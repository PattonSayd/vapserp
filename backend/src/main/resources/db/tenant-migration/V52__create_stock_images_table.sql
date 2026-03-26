-- Create stock_images table for storing multiple images per stock
CREATE TABLE IF NOT EXISTS stock_images (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    stock_id UUID NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    object_name VARCHAR(500) NOT NULL,
    content_type VARCHAR(100),
    file_size BIGINT,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    display_order INTEGER NOT NULL DEFAULT 0,
    alt_text VARCHAR(500),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_by UUID,
    created_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    created_by UUID,
    modified_by UUID,
    CONSTRAINT fk_stock_images_stock FOREIGN KEY (stock_id) REFERENCES stocks(id) ON DELETE CASCADE
);

-- Create indexes for better query performance
CREATE INDEX idx_stock_image_stock_id ON stock_images(stock_id);
CREATE INDEX idx_stock_image_is_primary ON stock_images(is_primary);