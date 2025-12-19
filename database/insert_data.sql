TRUNCATE TABLE PRODUCTS, COLORS, SIZES RESTART IDENTITY CASCADE;

INSERT INTO COLORS (color_name)
VALUES
('Black'),
('White'),
('Burgundy Crush'),
('Sea Salt'),
('Silver'),
('Blue'),
('Grey'),
('Crystal Sky');

INSERT INTO SIZES (size_label)
VALUES
('UK 6'),
('UK 7'),
('UK 8'),
('UK 9'),
('UK 10'),
('UK 13C')
ON CONFLICT (size_label) DO NOTHING;

INSERT INTO PRODUCTS (
    brand,
    model,
    category,
    price,
    description
)
VALUES 
('Nike', 'Air Max Phenomena', 'Women''s Shoes', 689.00, 'The Air Max Phenomena reimagines the Air Max SNDR as a sleek loafer. Premium materials combined with Max Air cushioning makes it comfortable enough to wear all day and stylish enough to wear all night.'),
('Nike', 'P-6000', 'Unisex Shoes', 389.00,'The Nike P-6000 draws on the 2006 Nike Air Pegasus, bringing you a mash-up of iconic style that is breathable, comfortable and evocative of that early-2000s vibe.'),
('Nike', 'Air Max Phenomenas', 'Men''s Shoes', 499.00, 'Inspired by the original low-profile tennis shoes, this Nike Killshot 2 upgrade uses glossy synthetic leather and detachable fold-over tongue flaps to create a fresh take on an old-school look. And it wouldn''t be a tennis shoe without the rubber sole''s reliable traction.'),
('New Balance', '1000 Series', 'Unisex Shoes', 399.00, 'The reissued 1000 brings a turn of the millennium classic out of the archives. Originally released in 1999, the 1000 embodied the era''s bold, futuristic styling with a streamlined, yet intricately detailed design. The standard mesh upper and suede overlay design is inverted, with mesh underlays, emerging from the more prominent overlay panels, for a refined, tech-inspired look. A segmented sole unit features ABZORB cushioning at the heel and forefoot, with a Stability Web midfoot shank.'),
('New Balance', '1906R Series', 'Men''s Shoes', 569.00, 'The 1906R, like its cousins the 2002R and the 860v2, is led by a sole unit featuring a combination of flexible ACTEVA LITE cushioning, shock absorbing N-ergy, and segmented ABZORB SBS pods at the heel. This hi-tech approach is also reflected in the 1906R''s upper design, which features open-holed mesh and a series of curvilinear synthetic overlays. This distinctive take on the era''s design conventions offers a refined execution of high-performance heritage.'),
('New Balance', '5740 Series', 'Women''s Shoes', 569.00, 'If we only made one running shoe, it would be the Fresh Foam X 1080. The unique combination of reliable comfort and high performance offers versatility that spans from every day to race day. The Fresh Foam X midsole cushioning is built for smooth transitions from landing to push-off, while a soft, premium upper provides support and breathability. Updates to the v14 include a new, triple jacquard mesh upper with increased breathability in key areas, an updated outsole for a propulsive feeling, and additional rubber in high wear areas for added durability.'),
('Adidas', 'Ultimashow 2.0 Shoes', 'Men''s Shoes', 249.00, 'Built for pillow-soft comfort, the adidas Ultimashow 2.0 shoes take your weekend style from running errands to rooftop sunsets. A Cloudfoam midsole delivers lightweight cushioning as you dash between brunch dates and shopping sprees. Iconic TPU details and a mesh upper add street-ready style while keeping your feet cool. This product features at least 20% recycled materials. By reusing materials that have already been created, we help to reduce waste and our reliance on finite resources and reduce the footprint of the products we make.'),
('Adidas', 'Superstar Shoes', 'Women''s Shoes', 499.00, 'Although they made their debut on the hardwood, the adidas Campus shoes were quickly adopted just about everywhere else. With this pair, we move the iconic silhouette in another direction and add modern materials, colours and proportions. They''re done with a premium leather upper lined with soft textile terry fabric, with all of it riding on an off-white midsole — a clear connect to the Campus legacy.'),
('Adidas', 'Adidas Disney Samba Jane Shoes', 'Kid''s Shoes', 249.00,'Let your little one step into a world of fun with the adidas Disney Samba Jane shoes. Inspired by the classic Samba silhouette, these shoes feature playful Disney-themed details that add a touch of magic to every step. The soft textile upper ensures comfort, while the durable rubber outsole provides traction for all their adventures. Perfect for everyday wear, these shoes are sure to bring smiles and style to your kid''s wardrobe.');

INSERT INTO PRODUCT_COLORS (product_id, color_id, image_path)
VALUES
(1, 1, 'a'),
(1, 3, 'b'),
(2, 1, 'c'),
(2, 2, 'd'),
(3, 1, 'e'),
(4, 1, 'f'),
(4, 4, 'g'),
(5, 5, 'h'),
(6, 6, 'i'),
(6, 2, 'j'),
(7, 1, 'k'),
(7, 2, 'l'),
(7, 7, 'm'),
(8, 6, 'n'),
(8, 7, 'o'),
(9, 8, 'p');

-- PRODUCT 1 — Nike Air Max Phenomena (3 Sizes: UK 7, 8, 9)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(1, 3, 2), (1, 3, 3), (1, 3, 4), -- Burgundy
(1, 1, 2), (1, 1, 3), (1, 1, 4); -- Black

-- PRODUCT 2 — Nike P-6000 (4 Sizes: UK 6, 7, 8, 9)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(2, 1, 1), (2, 1, 2), (2, 1, 3), (2, 1, 4), -- Black
(2, 2, 1), (2, 2, 2), (2, 2, 3), (2, 2, 4); -- White

-- PRODUCT 3 — Nike Air Max Phenomenas Men (3 Sizes: UK 8, 9, 10)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(3, 1, 3), (3, 1, 4), (3, 1, 5); -- Black

-- PRODUCT 4 — New Balance 1000 Series (4 Sizes: UK 7, 8, 9, 10)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(4, 4, 2), (4, 4, 3), (4, 4, 4), (4, 4, 5), -- Sea Salt
(4, 1, 2), (4, 1, 3), (4, 1, 4), (4, 1, 5); -- Black

-- PRODUCT 5 — New Balance 1906R Series (3 Sizes: UK 8, 9, 10)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(5, 5, 3), (5, 5, 4), (5, 5, 5); -- Silver

-- PRODUCT 6 — New Balance 5740 Series (3 Sizes: UK 6, 7, 8)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(6, 6, 1), (6, 6, 2), (6, 6, 3), -- Blue
(6, 2, 1), (6, 2, 2), (6, 2, 3); -- White

-- PRODUCT 7 — Adidas Ultimashow 2.0 (4 Sizes: UK 6, 7, 8, 9)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(7, 1, 1), (7, 1, 2), (7, 1, 3), (7, 1, 4), -- Black
(7, 2, 1), (7, 2, 2), (7, 2, 3), (7, 2, 4), -- White
(7, 7, 1), (7, 7, 2), (7, 7, 3), (7, 7, 4); -- Grey

-- PRODUCT 8 — Adidas Superstar (3 Sizes: UK 7, 8, 9)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(8, 6, 2), (8, 6, 3), (8, 6, 4), -- Blue
(8, 7, 2), (8, 7, 3), (8, 7, 4); -- Grey

-- PRODUCT 9 — Adidas Disney Samba Jane (1 Size: UK 13C)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(9, 8, 6);

-- PRODUCT 1 — Nike Air Max Phenomena
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(1, 3, 2, 19, 20), (1, 3, 3, 70, 35), (1, 3, 4, 34, 10), -- Burgundy (UK 7, 8, 9)
(1, 1, 2, 67, 35), (1, 1, 3, 22, 15), (1, 1, 4, 31, 20); -- Black (UK 7, 8, 9)

-- PRODUCT 2 — Nike P-6000
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(2, 1, 1, 7, 25), (2, 1, 2, 42, 15), (2, 1, 3, 60, 30), (2, 1, 4, 25, 10), -- Black (UK 6-9)
(2, 2, 1, 40, 25), (2, 2, 2, 18, 30), (2, 2, 3, 65, 35), (2, 2, 4, 9, 15);  -- White (UK 6-9)

-- PRODUCT 3 — Nike Air Max Phenomenas (Men's)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(3, 1, 3, 15, 20), (3, 1, 4, 67, 25), (3, 1, 5, 23, 15); -- Black (UK 8, 9, 10)

-- PRODUCT 4 — New Balance 1000 Series
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(4, 4, 2, 29, 30), (4, 4, 3, 64, 35), (4, 4, 4, 9, 15), (4, 4, 5, 15, 10), -- Sea Salt (UK 7-10)
(4, 1, 2, 37, 30), (4, 1, 3, 55, 35), (4, 1, 4, 19, 15), (4, 1, 5, 6, 10);  -- Black (UK 7-10)

-- PRODUCT 5 — New Balance 1906R Series
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(5, 5, 3, 59, 20), (5, 5, 4, 13, 25), (5, 5, 5, 41, 30); -- Silver (UK 8, 9, 10)

-- PRODUCT 6 — New Balance 5740 Series
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(6, 6, 1, 63, 25), (6, 6, 2, 17, 15), (6, 6, 3, 35, 30), -- Blue (UK 6, 7, 8)
(6, 2, 1, 14, 25), (6, 2, 2, 37, 30), (6, 2, 3, 65, 35); -- White (UK 6, 7, 8)

-- PRODUCT 7 — Adidas Ultimashow 2.0
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(7, 1, 1, 12, 15), (7, 1, 2, 38, 20), (7, 1, 3, 7, 20), (7, 1, 4, 64, 25), -- Black (UK 6-9)
(7, 2, 1, 9, 10), (7, 2, 2, 27, 15), (7, 2, 3, 60, 20), (7, 2, 4, 15, 25), -- White (UK 6-9)
(7, 7, 1, 6, 10), (7, 7, 2, 41, 15), (7, 7, 3, 16, 20), (7, 7, 4, 58, 25); -- Grey (UK 6-9)

-- PRODUCT 8 — Adidas Superstar
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(8, 6, 2, 19, 15), (8, 6, 3, 63, 30), (8, 6, 4, 28, 10), -- Blue (UK 7, 8, 9)
(8, 7, 2, 24, 15), (8, 7, 3, 69, 30), (8, 7, 4, 10, 10); -- Grey (UK 7, 8, 9)

-- PRODUCT 9 — Adidas Disney Samba Jane
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(9, 8, 6, 70, 20); -- Crystal Sky (UK 13C)