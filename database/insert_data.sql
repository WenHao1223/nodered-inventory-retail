INSERT INTO COLORS (color_name)
VALUES
('Black'),
('Pure Platinum'),
('White'),
('Burgundy Crush'),
('Sea Salt'),
('Castlerock'),
('Silver'),
('Blue'),
('Grey'),
('Green'),
('Crystal Sky');

INSERT INTO SIZES (size_label)
VALUES
('UK 1'),
('UK 2'),
('UK 2.5'),
('UK 3'),
('UK 3.5'),
('UK 4'),
('UK 4.5'),
('UK 5'),
('UK 5.5'),
('UK 6'),
('UK 6.5'),
('UK 7'),
('UK 7.5'),
('UK 8'),
('UK 8.5'),
('UK 9'),
('UK 9.5'),
('UK 10'),
('UK 10.5'),
('UK 11'),
('UK 11.5'),
('UK 12'),
('UK 7C'),
('UK 8C'),
('UK 9C'),
('UK 10C'),
('UK 11C'),
('UK 12C'),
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
(1, 4, 'b'),
(2, 1, 'c'),
(2, 2, 'r'),
(2, 3, 'd'),
(3, 1, 'e'),
(4, 1, 'f'),
(4, 5, 'g'),
(5, 6, 'h'),
(5, 7, 'i'),
(6, 3, 'j'),
(6, 8, 'k'),
(7, 1, 'n'),
(7, 3, 'l'),
(7, 9, 'm'),
(8, 8, 'o'),
(8, 9, 'p'),
(8, 10, 'q'),
(9, 11, 's');

-- PRODUCT 1 — Nike Air Max Phenomena in Burgundy Crush
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(1, 4, 3),
(1, 4, 4),
(1, 4, 5),
(1, 4, 6),
(1, 4, 7),
(1, 4, 8),
(1, 4, 9),
(1, 4, 10),
(1, 4, 11),
(1, 4, 12),
(1, 4, 13);

-- PRODUCT 1 — Nike Air Max Phenomena in Black
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(1, 1, 3),
(1, 1, 4),
(1, 1, 5),
(1, 1, 6),
(1, 1, 7),
(1, 1, 8),
(1, 1, 9),
(1, 1, 10),
(1, 1, 11),
(1, 1, 12),
(1, 1, 13),
(1, 1, 14),
(1, 1, 15);

-- PRODUCT 2 — Nike P-6000 in Black
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(2, 1, 4),
(2, 1, 5),
(2, 1, 6),
(2, 1, 7),
(2, 1, 8),
(2, 1, 9),
(2, 1, 10),
(2, 1, 11),
(2, 1, 12),
(2, 1, 13),
(2, 1, 14),
(2, 1, 15),
(2, 1, 16),
(2, 1, 17),
(2, 1, 18);

-- PRODUCT 2 — Nike P-6000 in Pure Platinum
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(2, 2, 4),
(2, 2, 5),
(2, 2, 6),
(2, 2, 7),
(2, 2, 8),
(2, 2, 9),
(2, 2, 10),
(2, 2, 11),
(2, 2, 12),
(2, 2, 13),
(2, 2, 14),
(2, 2, 15),
(2, 2, 16),
(2, 2, 17),
(2, 2, 18);

-- PRODUCT 2 — Nike P-6000 in White
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(2, 3, 4),
(2, 3, 5),
(2, 3, 6),
(2, 3, 7),
(2, 3, 8),
(2, 3, 9),
(2, 3, 10),
(2, 3, 11),
(2, 3, 12),
(2, 3, 13),
(2, 3, 14),
(2, 3, 15),
(2, 3, 16),
(2, 3, 17),
(2, 3, 18);

-- PRODUCT 3 — Nike Air Max Phenomenas in Black
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(3, 1, 10),
(3, 1, 11),
(3, 1, 12),
(3, 1, 13),
(3, 1, 14),
(3, 1, 15),
(3, 1, 16),
(3, 1, 17),
(3, 1, 18),
(3, 1, 19),
(3, 1, 20),
(3, 1, 21),
(3, 1, 22);

-- PRODUCT 4 — New Balance 1000 Series in Sea Salt
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(4, 5, 4),
(4, 5, 5),
(4, 5, 6),
(4, 5, 7),
(4, 5, 8),
(4, 5, 9),
(4, 5, 10),
(4, 5, 11),
(4, 5, 12),
(4, 5, 13),
(4, 5, 14),
(4, 5, 15),
(4, 5, 16),
(4, 5, 17),
(4, 5, 18),
(4, 5, 19),
(4, 5, 20),
(4, 5, 21),
(4, 5, 22);

-- PRODUCT 4 — New Balance 1000 Series in Black
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(4, 1, 4),
(4, 1, 5),
(4, 1, 6),
(4, 1, 7),
(4, 1, 8),
(4, 1, 9),
(4, 1, 10),
(4, 1, 11),
(4, 1, 12),
(4, 1, 13),
(4, 1, 14),
(4, 1, 15),
(4, 1, 16),
(4, 1, 17),
(4, 1, 18),
(4, 1, 19),
(4, 1, 20),
(4, 1, 21),
(4, 1, 22);

-- PRODUCT 5 — New Balance 1906R Series in Castlerock
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(5, 6, 10),
(5, 6, 11),
(5, 6, 12),
(5, 6, 13),
(5, 6, 14),
(5, 6, 15),
(5, 6, 16),
(5, 6, 17),
(5, 6, 18),
(5, 6, 19),
(5, 6, 20),
(5, 6, 21),
(5, 6, 22);

-- PRODUCT 5 — New Balance 1906R Series in Silver
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(5, 7, 10),
(5, 7, 11),
(5, 7, 12),
(5, 7, 13),
(5, 7, 14),
(5, 7, 15),
(5, 7, 16),
(5, 7, 17),
(5, 7, 18),
(5, 7, 19),
(5, 7, 20),
(5, 7, 21),
(5, 7, 22);

-- PRODUCT 6 — New Balance 5740 Series in Blue
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(6, 8, 3),
(6, 8, 4),
(6, 8, 5),
(6, 8, 6),
(6, 8, 7),
(6, 8, 8),
(6, 8, 9),
(6, 8, 10),
(6, 8, 11),
(6, 8, 12),
(6, 8, 13);

-- PRODUCT 6 — New Balance 5740 Series in White
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(6, 3, 3),
(6, 3, 4),
(6, 3, 5),
(6, 3, 6),
(6, 3, 7),
(6, 3, 8),
(6, 3, 9),
(6, 3, 10),
(6, 3, 11),
(6, 3, 12),
(6, 3, 13);

-- PRODUCT 7 — Adidas Ultimashow 2.0 Shoes in Black
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(7, 1, 10),
(7, 1, 11),
(7, 1, 12),
(7, 1, 13),
(7, 1, 14),
(7, 1, 15),
(7, 1, 16),
(7, 1, 17),
(7, 1, 18),
(7, 1, 19),
(7, 1, 20),
(7, 1, 21),
(7, 1, 22);

-- PRODUCT 7 — Adidas Ultimashow 2.0 Shoes in White
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(7, 3, 10),
(7, 3, 11),
(7, 3, 12),
(7, 3, 13),
(7, 3, 14),
(7, 3, 15),
(7, 3, 16),
(7, 3, 17),
(7, 3, 18),
(7, 3, 19),
(7, 3, 20),
(7, 3, 21),
(7, 3, 22);

-- PRODUCT 7 — Adidas Ultimashow 2.0 Shoes in Grey
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(7, 9, 10),
(7, 9, 11),
(7, 9, 12),
(7, 9, 13),
(7, 9, 14),
(7, 9, 15),
(7, 9, 16),
(7, 9, 17),
(7, 9, 18),
(7, 9, 19),
(7, 9, 20),
(7, 9, 21),
(7, 9, 22);

-- PRODUCT 8 — Adidas Superstar Shoes in Blue
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(8, 8, 3),
(8, 8, 4),
(8, 8, 5),
(8, 8, 6),
(8, 8, 7),
(8, 8, 8),
(8, 8, 9),
(8, 8, 10),
(8, 8, 11),
(8, 8, 12),
(8, 8, 13);

-- PRODUCT 8 — Adidas Superstar Shoes in Green
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(8, 10, 3),
(8, 10, 4),
(8, 10, 5),
(8, 10, 6),
(8, 10, 7),
(8, 10, 8),
(8, 10, 9),
(8, 10, 10),
(8, 10, 11),
(8, 10, 12),
(8, 10, 13);

-- PRODUCT 8 — Adidas Superstar Shoes in Grey
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(8, 9, 3),
(8, 9, 4),
(8, 9, 5),
(8, 9, 6),
(8, 9, 7),
(8, 9, 8),
(8, 9, 9),
(8, 9, 10),
(8, 9, 11),
(8, 9, 12),
(8, 9, 13);

-- PRODUCT 9 — Adidas Disney Samba Jane Shoes in Crystal Sky
INSERT INTO PRODUCT_COLOR_SIZES (product_id, color_id, size_id) VALUES
(9, 11, 23),
(9, 11, 24),
(9, 11, 25),
(9, 11, 26),
(9, 11, 27),
(9, 11, 28),
(9, 11, 29),
(9, 11, 1),
(9, 11, 2),
(9, 11, 4);

-- Insert stock data for PRODUCT 1 — Nike Air Max Phenomena in Burgundy Crush
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(1, 4, 3, 12, 15),
(1, 4, 4, 45, 25),
(1, 4, 5, 28, 10),
(1, 4, 6, 63, 30),
(1, 4, 7, 19, 20),
(1, 4, 8, 70, 35),
(1, 4, 9, 34, 10),
(1, 4, 10, 8, 15),
(1, 4, 11, 52, 25),
(1, 4, 12, 17, 20),
(1, 4, 13, 41, 30);

-- Insert stock data for PRODUCT 1 — Nike Air Max Phenomena in Black
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(1, 1, 3, 9, 20),
(1, 1, 4, 36, 10),
(1, 1, 5, 14, 25),
(1, 1, 6, 58, 30),
(1, 1, 7, 67, 35),
(1, 1, 8, 22, 15),
(1, 1, 9, 31, 20),
(1, 1, 10, 5, 10),
(1, 1, 11, 49, 15),
(1, 1, 12, 26, 25),
(1, 1, 13, 60, 30),
(1, 1, 14, 11, 10),
(1, 1, 15, 38, 35);

-- Insert stock data for PRODUCT 2 — Nike P-6000 in Black
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(2, 1, 4, 12, 15),
(2, 1, 5, 35, 20),
(2, 1, 6, 18, 20),
(2, 1, 7, 7, 25),
(2, 1, 8, 42, 15),
(2, 1, 9, 60, 30),
(2, 1, 10, 25, 10),
(2, 1, 11, 9, 10),
(2, 1, 12, 14, 15),
(2, 1, 13, 55, 20),
(2, 1, 14, 33, 10),
(2, 1, 15, 6, 10),
(2, 1, 16, 48, 10),
(2, 1, 17, 21, 10),
(2, 1, 18, 67, 10);

-- Insert stock data for PRODUCT 2 — Nike P-6000 in Pure Platinum
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(2, 2, 4, 8, 10),
(2, 2, 5, 27, 15),
(2, 2, 6, 41, 20),
(2, 2, 7, 19, 25),
(2, 2, 8, 63, 30),
(2, 2, 9, 10, 35),
(2, 2, 10, 34, 15),
(2, 2, 11, 58, 10),
(2, 2, 12, 70, 10),
(2, 2, 13, 15, 10),
(2, 2, 14, 22, 10),
(2, 2, 15, 46, 10),
(2, 2, 16, 5, 10),
(2, 2, 17, 31, 10),
(2, 2, 18, 52, 10);

-- Insert stock data for PRODUCT 2 — Nike P-6000 in White
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(2, 3, 4, 6, 10),
(2, 3, 5, 14, 15),
(2, 3, 6, 29, 20),
(2, 3, 7, 40, 25),
(2, 3, 8, 18, 30),
(2, 3, 9, 65, 35),
(2, 3, 10, 9, 15),
(2, 3, 11, 54, 10),
(2, 3, 12, 37, 10),
(2, 3, 13, 12, 10),
(2, 3, 14, 26, 10),
(2, 3, 15, 48, 10),
(2, 3, 16, 7, 10),
(2, 3, 17, 33, 10),
(2, 3, 18, 61, 10);

-- Insert stock data for PRODUCT 3 — Nike Air Max Phenomenas in Black
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(3, 1, 10, 8, 15),
(3, 1, 11, 42, 20),
(3, 1, 12, 15, 20),
(3, 1, 13, 67, 25),
(3, 1, 14, 23, 15),
(3, 1, 15, 9, 30),
(3, 1, 16, 31, 10),
(3, 1, 17, 54, 10),
(3, 1, 18, 18, 15),
(3, 1, 19, 6, 20),
(3, 1, 20, 49, 10),
(3, 1, 21, 27, 10),
(3, 1, 22, 62, 10);

-- Insert stock data for PRODUCT 4 — New Balance 1000 Series in Sea Salt
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(4, 5, 4, 12, 10),
(4, 5, 5, 47, 15),
(4, 5, 6, 18, 20),
(4, 5, 7, 6, 25),
(4, 5, 8, 29, 30),
(4, 5, 9, 64, 35),
(4, 5, 10, 9, 15),
(4, 5, 11, 15, 10),
(4, 5, 12, 52, 10),
(4, 5, 13, 33, 10),
(4, 5, 14, 7, 10),
(4, 5, 15, 41, 10),
(4, 5, 16, 26, 10),
(4, 5, 17, 58, 10),
(4, 5, 18, 10, 10),
(4, 5, 19, 35, 10),
(4, 5, 20, 22, 10),
(4, 5, 21, 67, 10),
(4, 5, 22, 14, 10);

-- Insert stock data for PRODUCT 4 — New Balance 1000 Series in Black
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(4, 1, 4, 8, 10),
(4, 1, 5, 24, 15),
(4, 1, 6, 61, 20),
(4, 1, 7, 11, 25),
(4, 1, 8, 37, 30),
(4, 1, 9, 55, 35),
(4, 1, 10, 19, 15),
(4, 1, 11, 6, 10),
(4, 1, 12, 48, 10),
(4, 1, 13, 30, 10),
(4, 1, 14, 13, 10),
(4, 1, 15, 42, 10),
(4, 1, 16, 27, 10),
(4, 1, 17, 69, 10),
(4, 1, 18, 10, 10),
(4, 1, 19, 34, 10),
(4, 1, 20, 21, 10),
(4, 1, 21, 59, 10),
(4, 1, 22, 16, 10);

-- Insert stock data for PRODUCT 5 — New Balance 1906R Series in Castlerock
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(5, 6, 10, 14, 15),
(5, 6, 11, 38, 20),
(5, 6, 12, 9, 20),
(5, 6, 13, 62, 25),
(5, 6, 14, 17, 15),
(5, 6, 15, 45, 30),
(5, 6, 16, 28, 10),
(5, 6, 17, 70, 10),
(5, 6, 18, 11, 15),
(5, 6, 19, 33, 20),
(5, 6, 20, 6, 10),
(5, 6, 21, 54, 10),
(5, 6, 22, 21, 10);

-- Insert stock data for PRODUCT 5 — New Balance 1906R Series in Silver
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(5, 7, 10, 8, 10),
(5, 7, 11, 26, 15),
(5, 7, 12, 59, 20),
(5, 7, 13, 13, 25),
(5, 7, 14, 41, 30),
(5, 7, 15, 67, 35),
(5, 7, 16, 19, 15),
(5, 7, 17, 35, 10),
(5, 7, 18, 7, 10),
(5, 7, 19, 52, 10),
(5, 7, 20, 24, 10),
(5, 7, 21, 60, 10),
(5, 7, 22, 15, 10);

-- Insert stock data for PRODUCT 6 — New Balance 5740 Series in Blue
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(6, 8, 3, 12, 15),
(6, 8, 4, 48, 20),
(6, 8, 5, 9, 20),
(6, 8, 6, 63, 25),
(6, 8, 7, 17, 15),
(6, 8, 8, 35, 30),
(6, 8, 9, 28, 10),
(6, 8, 10, 70, 10),
(6, 8, 11, 6, 15),
(6, 8, 12, 41, 20),
(6, 8, 13, 22, 10);

-- Insert stock data for PRODUCT 6 — New Balance 5740 Series in White
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(6, 3, 3, 8, 10),
(6, 3, 4, 26, 15),
(6, 3, 5, 59, 20),
(6, 3, 6, 14, 25),
(6, 3, 7, 37, 30),
(6, 3, 8, 65, 35),
(6, 3, 9, 11, 15),
(6, 3, 10, 33, 10),
(6, 3, 11, 7, 10),
(6, 3, 12, 52, 10),
(6, 3, 13, 19, 10);

-- Insert stock data for PRODUCT 7 — Adidas Ultimashow 2.0 Shoes in Black
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(7,1,10,12,15),
(7,1,11,38,20),
(7,1,12,7,20),
(7,1,13,64,25),
(7,1,14,19,15),
(7,1,15,55,30),
(7,1,16,31,10),
(7,1,17,6,10),
(7,1,18,48,15),
(7,1,19,22,20),
(7,1,20,70,10),
(7,1,21,14,10),
(7,1,22,36,10);

-- Insert stock data for PRODUCT 7 — Adidas Ultimashow 2.0 Shoes in White
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(7,3,10,9,10),
(7,3,11,27,15),
(7,3,12,60,20),
(7,3,13,15,25),
(7,3,14,42,30),
(7,3,15,8,35),
(7,3,16,33,15),
(7,3,17,67,10),
(7,3,18,21,10),
(7,3,19,5,10),
(7,3,20,49,10),
(7,3,21,18,10),
(7,3,22,35,10);

-- Insert stock data for PRODUCT 7 — Adidas Ultimashow 2.0 Shoes in Grey
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(7,9,10,6,10),
(7,9,11,41,15),
(7,9,12,16,20),
(7,9,13,58,25),
(7,9,14,24,30),
(7,9,15,69,35),
(7,9,16,10,15),
(7,9,17,32,10),
(7,9,18,53,10),
(7,9,19,13,10),
(7,9,20,45,10),
(7,9,21,7,10),
(7,9,22,30,10);

-- Insert stock data for PRODUCT 8 — Adidas Superstar Shoes in Blue
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(8,8,3,12,15),
(8,8,4,38,20),
(8,8,5,7,20),
(8,8,6,55,25),
(8,8,7,19,15),
(8,8,8,63,30),
(8,8,9,28,10),
(8,8,10,6,10),
(8,8,11,41,15),
(8,8,12,17,20),
(8,8,13,70,10);

-- Insert stock data for PRODUCT 8 — Adidas Superstar Shoes in Grey
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(8,9,3,6,15),
(8,9,4,45,20),
(8,9,5,16,20),
(8,9,6,59,25),
(8,9,7,24,15),
(8,9,8,69,30),
(8,9,9,10,10),
(8,9,10,32,10),
(8,9,11,53,15),
(8,9,12,13,20),
(8,9,13,30,10);

-- Insert stock data for PRODUCT 8 — Adidas Superstar Shoes in Green
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(8,10,3,9,10),
(8,10,4,26,15),
(8,10,5,61,20),
(8,10,6,14,25),
(8,10,7,42,30),
(8,10,8,67,35),
(8,10,9,21,15),
(8,10,10,5,10),
(8,10,11,33,10),
(8,10,12,48,10),
(8,10,13,18,10);

-- Insert stock data for PRODUCT 9 — Adidas Disney Samba Jane Shoes in Crystal Sky
INSERT INTO PRODUCT_STOCK (product_id, color_id, size_id, stock, threshold) VALUES
(9,11,23,12,15),
(9,11,24,45,20),
(9,11,25,18,20),
(9,11,26,63,25),
(9,11,27,9,15),
(9,11,28,54,30),
(9,11,29,27,10),
(9,11,1,6,10),
(9,11,2,38,15),
(9,11,4,70,20);