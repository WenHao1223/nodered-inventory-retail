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
('UK 3'),
('UK 4'),
('UK 5'),
('UK 6'),
('UK 7'),
('UK 8'),
('UK 9'),
('UK 10'),
('UK 11'),
('UK 12'),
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

-- PRODUCT 1 — Nike Air Max Phenomena in Burgundy Crush (Color ID: 3)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(1, 3, 1), -- UK 3
(1, 3, 2), -- UK 4
(1, 3, 3), -- UK 5
(1, 3, 4), -- UK 6
(1, 3, 5); -- UK 7

-- PRODUCT 1 — Nike Air Max Phenomena in Black (Color ID: 1)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(1, 1, 1), -- UK 3
(1, 1, 2), -- UK 4
(1, 1, 3), -- UK 5
(1, 1, 4), -- UK 6
(1, 1, 5), -- UK 7
(1, 1, 6); -- UK 8

-- PRODUCT 2 — Nike P-6000 in Black (Color ID: 1)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(2, 1, 1), -- UK 3
(2, 1, 2), -- UK 4
(2, 1, 3), -- UK 5
(2, 1, 4), -- UK 6
(2, 1, 5), -- UK 7
(2, 1, 6), -- UK 8
(2, 1, 7), -- UK 9
(2, 1, 8); -- UK 10

-- PRODUCT 2 — Nike P-6000 in White (Color ID: 2)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(2, 2, 1), -- UK 3
(2, 2, 2), -- UK 4
(2, 2, 3), -- UK 5
(2, 2, 4), -- UK 6
(2, 2, 5), -- UK 7
(2, 2, 6), -- UK 8
(2, 2, 7), -- UK 9
(2, 2, 8); -- UK 10

-- PRODUCT 3 — Nike Air Max Phenomenas (Men's) in Black (Color ID: 1)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(3, 1, 4), -- UK 6
(3, 1, 5), -- UK 7
(3, 1, 6), -- UK 8
(3, 1, 7), -- UK 9
(3, 1, 8), -- UK 10
(3, 1, 9), -- UK 11
(3, 1, 10);-- UK 12

-- PRODUCT 4 — New Balance 1000 Series in Sea Salt (Color ID: 4)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(4, 4, 1), -- UK 3
(4, 4, 2), -- UK 4
(4, 4, 3), -- UK 5
(4, 4, 4), -- UK 6
(4, 4, 5), -- UK 7
(4, 4, 6), -- UK 8
(4, 4, 7), -- UK 9
(4, 4, 8), -- UK 10
(4, 4, 9), -- UK 11
(4, 4, 10);-- UK 12

-- PRODUCT 4 — New Balance 1000 Series in Black (Color ID: 1)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(4, 1, 1), -- UK 3
(4, 1, 2), -- UK 4
(4, 1, 3), -- UK 5
(4, 1, 4), -- UK 6
(4, 1, 5), -- UK 7
(4, 1, 6), -- UK 8
(4, 1, 7), -- UK 9
(4, 1, 8), -- UK 10
(4, 1, 9), -- UK 11
(4, 1, 10);-- UK 12

-- PRODUCT 5 — New Balance 1906R Series in Silver (Color ID: 5)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(5, 5, 4), -- UK 6
(5, 5, 5), -- UK 7
(5, 5, 6), -- UK 8
(5, 5, 7), -- UK 9
(5, 5, 8), -- UK 10
(5, 5, 9), -- UK 11
(5, 5, 10);-- UK 12

-- PRODUCT 6 — New Balance 5740 Series in Blue (Color ID: 6)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(6, 6, 1), -- UK 3
(6, 6, 2), -- UK 4
(6, 6, 3), -- UK 5
(6, 6, 4), -- UK 6
(6, 6, 5); -- UK 7

-- PRODUCT 6 — New Balance 5740 Series in White (Color ID: 2)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(6, 2, 1), -- UK 3
(6, 2, 2), -- UK 4
(6, 2, 3), -- UK 5
(6, 2, 4), -- UK 6
(6, 2, 5); -- UK 7

-- PRODUCT 7 — Adidas Ultimashow 2.0 in Black (Color ID: 1)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(7, 1, 4), -- UK 6
(7, 1, 5), -- UK 7
(7, 1, 6), -- UK 8
(7, 1, 7), -- UK 9
(7, 1, 8), -- UK 10
(7, 1, 9), -- UK 11
(7, 1, 10);-- UK 12

-- PRODUCT 7 — Adidas Ultimashow 2.0 in White (Color ID: 2)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(7, 2, 4), -- UK 6
(7, 2, 5), -- UK 7
(7, 2, 6), -- UK 8
(7, 2, 7), -- UK 9
(7, 2, 8), -- UK 10
(7, 2, 9), -- UK 11
(7, 2, 10);-- UK 12

-- PRODUCT 7 — Adidas Ultimashow 2.0 in Grey (Color ID: 7)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(7, 7, 4), -- UK 6
(7, 7, 5), -- UK 7
(7, 7, 6), -- UK 8
(7, 7, 7), -- UK 9
(7, 7, 8), -- UK 10
(7, 7, 9), -- UK 11
(7, 7, 10);-- UK 12

-- PRODUCT 8 — Adidas Superstar in Blue (Color ID: 6)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(8, 6, 1), -- UK 3
(8, 6, 2), -- UK 4
(8, 6, 3), -- UK 5
(8, 6, 4), -- UK 6
(8, 6, 5); -- UK 7

-- PRODUCT 8 — Adidas Superstar in Grey (Color ID: 7)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(8, 7, 1), -- UK 3
(8, 7, 2), -- UK 4
(8, 7, 3), -- UK 5
(8, 7, 4), -- UK 6
(8, 7, 5); -- UK 7

-- PRODUCT 9 — Adidas Disney Samba Jane in Crystal Sky (Color ID: 8)
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(9, 8, 11); -- UK 13C

-- PRODUCT 1 — Nike Air Max Phenomena in Burgundy Crush (Color ID: 3)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(1, 3, 1, 12, 15), -- UK 3
(1, 3, 2, 45, 25), -- UK 4
(1, 3, 3, 28, 10), -- UK 5
(1, 3, 4, 63, 30), -- UK 6
(1, 3, 5, 19, 20); -- UK 7

-- PRODUCT 1 — Nike Air Max Phenomena in Black (Color ID: 1)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(1, 1, 1, 9, 20),  -- UK 3
(1, 1, 2, 36, 10), -- UK 4
(1, 1, 3, 14, 25), -- UK 5
(1, 1, 4, 58, 30), -- UK 6
(1, 1, 5, 67, 35), -- UK 7
(1, 1, 6, 22, 15); -- UK 8

-- PRODUCT 2 — Nike P-6000 in Black (Color ID: 1)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(2, 1, 1, 12, 15), -- UK 3
(2, 1, 2, 35, 20), -- UK 4
(2, 1, 3, 18, 20), -- UK 5
(2, 1, 4, 7, 25),  -- UK 6
(2, 1, 5, 42, 15), -- UK 7
(2, 1, 6, 60, 30), -- UK 8
(2, 1, 7, 25, 10), -- UK 9
(2, 1, 8, 9, 10);  -- UK 10

-- PRODUCT 2 — Nike P-6000 in White (Color ID: 2)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(2, 2, 1, 6, 10),  -- UK 3
(2, 2, 2, 14, 15), -- UK 4
(2, 2, 3, 29, 20), -- UK 5
(2, 2, 4, 40, 25), -- UK 6
(2, 2, 5, 18, 30), -- UK 7
(2, 2, 6, 65, 35), -- UK 8
(2, 2, 7, 9, 15),  -- UK 9
(2, 2, 8, 54, 10); -- UK 10

-- PRODUCT 3 — Nike Air Max Phenomenas (Men's) in Black (Color ID: 1)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(3, 1, 4, 8, 15),  -- UK 6
(3, 1, 5, 42, 20), -- UK 7
(3, 1, 6, 15, 20), -- UK 8
(3, 1, 7, 67, 25), -- UK 9
(3, 1, 8, 23, 15), -- UK 10
(3, 1, 9, 9, 30),  -- UK 11
(3, 1, 10, 31, 10);-- UK 12

-- PRODUCT 4 — New Balance 1000 Series in Sea Salt (Color ID: 4)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(4, 4, 1, 12, 10), -- UK 3
(4, 4, 2, 47, 15), -- UK 4
(4, 4, 3, 18, 20), -- UK 5
(4, 4, 4, 6, 25),  -- UK 6
(4, 4, 5, 29, 30), -- UK 7
(4, 4, 6, 64, 35), -- UK 8
(4, 4, 7, 9, 15),  -- UK 9
(4, 4, 8, 15, 10), -- UK 10
(4, 4, 9, 52, 10), -- UK 11
(4, 4, 10, 33, 10);-- UK 12

-- PRODUCT 4 — New Balance 1000 Series in Black (Color ID: 1)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(4, 1, 1, 8, 10),  -- UK 3
(4, 1, 2, 24, 15), -- UK 4
(4, 1, 3, 61, 20), -- UK 5
(4, 1, 4, 11, 25), -- UK 6
(4, 1, 5, 37, 30), -- UK 7
(4, 1, 6, 55, 35), -- UK 8
(4, 1, 7, 19, 15), -- UK 9
(4, 1, 8, 6, 10),  -- UK 10
(4, 1, 9, 48, 10), -- UK 11
(4, 1, 10, 30, 10);-- UK 12

-- PRODUCT 5 — New Balance 1906R Series in Silver (Color ID: 5)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(5, 5, 4, 8, 10),  -- UK 6
(5, 5, 5, 26, 15), -- UK 7
(5, 5, 6, 59, 20), -- UK 8
(5, 5, 7, 13, 25), -- UK 9
(5, 5, 8, 41, 30), -- UK 10
(5, 5, 9, 67, 35), -- UK 11
(5, 5, 10, 19, 15);-- UK 12

-- PRODUCT 6 — New Balance 5740 Series in Blue (Color ID: 6)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(6, 6, 1, 12, 15), -- UK 3
(6, 6, 2, 48, 20), -- UK 4
(6, 6, 3, 9, 20),  -- UK 5
(6, 6, 4, 63, 25), -- UK 6
(6, 6, 5, 17, 15); -- UK 7

-- PRODUCT 6 — New Balance 5740 Series in White (Color ID: 2)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(6, 2, 1, 8, 10),  -- UK 3
(6, 2, 2, 26, 15), -- UK 4
(6, 2, 3, 59, 20), -- UK 5
(6, 2, 4, 14, 25), -- UK 6
(6, 2, 5, 37, 30); -- UK 7

-- PRODUCT 7 — Adidas Ultimashow 2.0 in Black (Color ID: 1)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(7, 1, 4, 12, 15), -- UK 6
(7, 1, 5, 38, 20), -- UK 7
(7, 1, 6, 7, 20),  -- UK 8
(7, 1, 7, 64, 25), -- UK 9
(7, 1, 8, 19, 15), -- UK 10
(7, 1, 9, 55, 30), -- UK 11
(7, 1, 10, 31, 10);-- UK 12

-- PRODUCT 7 — Adidas Ultimashow 2.0 in White (Color ID: 2)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(7, 2, 4, 9, 10),  -- UK 6
(7, 2, 5, 27, 15), -- UK 7
(7, 2, 6, 60, 20), -- UK 8
(7, 2, 7, 15, 25), -- UK 9
(7, 2, 8, 42, 30), -- UK 10
(7, 2, 9, 8, 35),  -- UK 11
(7, 2, 10, 33, 15);-- UK 12

-- PRODUCT 7 — Adidas Ultimashow 2.0 in Grey (Color ID: 7)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(7, 7, 4, 6, 10),  -- UK 6
(7, 7, 5, 41, 15), -- UK 7
(7, 7, 6, 16, 20), -- UK 8
(7, 7, 7, 58, 25), -- UK 9
(7, 7, 8, 24, 30), -- UK 10
(7, 7, 9, 69, 35), -- UK 11
(7, 7, 10, 10, 15);-- UK 12

-- PRODUCT 8 — Adidas Superstar in Blue (Color ID: 6)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(8, 6, 1, 12, 15), -- UK 3
(8, 6, 2, 38, 20), -- UK 4
(8, 6, 3, 7, 20),  -- UK 5
(8, 6, 4, 55, 25), -- UK 6
(8, 6, 5, 19, 15); -- UK 7

-- PRODUCT 8 — Adidas Superstar in Grey (Color ID: 7)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(8, 7, 1, 6, 15),  -- UK 3
(8, 7, 2, 45, 20), -- UK 4
(8, 7, 3, 16, 20), -- UK 5
(8, 7, 4, 59, 25), -- UK 6
(8, 7, 5, 24, 15); -- UK 7

-- PRODUCT 9 — Adidas Disney Samba Jane in Crystal Sky (Color ID: 8)
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(9, 8, 11, 70, 20); -- UK 13C