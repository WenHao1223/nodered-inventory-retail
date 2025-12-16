1. PRODUCT
- `GET /products`
List all products with filtering (brand, category, price range, in-stock status).
- `GET /products/:product_id`
Get detailed info for a specific product.
- `POST /products`
Add a new product.
- `PUT /products/:product_id`
Update product details (name, price, description, etc.).
- `DELETE /products/:product_id`
Remove a product.

2. PRODUCT COLORS (images per color)
- `GET /products/:product_id/colors`
List all colors (with image paths) for a product.
- `POST /products/:product_id/colors`
Add a color (and image) to a product.
- `DELETE /products/:product_id/colors/:color_id`
Remove a color from a product.

3. PRODUCT COLOR SIZES (valid size options per color)
- `GET /products/:product_id/colors/:color_id/sizes`
List all sizes for a product color.
- `POST /products/:product_id/colors/:color_id/sizes`
Add a size to a product color.
- `DELETE /products/:product_id/colors/:color_id/sizes/:size_id`
Remove a size from a product color.

4. PRODUCT STOCK (inventory management)
- `GET /products/:product_id/colors/:color_id/sizes/:size_id/stock`
Get stock, threshold, and status for a specific product/color/size.
- `PUT /products/:product_id/colors/:color_id/sizes/:size_id/stock`
Update stock, threshold, or status for a specific product/color/size.

5. INVENTORY & ANALYTICS
- `GET /inventory/low-stock`
List all product/color/size combinations where stock < threshold.
- `GET /inventory/summary`
Get summary stats (total products, out-of-stock items, etc.).

6. Category/Brand Management
- `GET /brands`
List all brands.
- `GET /categories`
List all categories.