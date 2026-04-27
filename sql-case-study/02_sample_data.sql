-- ============================================================
-- FILE: 02_sample_data.sql
-- Project: SQL Data Analysis Case Study
-- Author: Bhavesh Raut
--
-- Realistic sample data for all 5 tables.
-- ~30 customers, 25 products, 65 orders, ~130 line items
--
-- Patterns I built in intentionally (so queries find things):
--   - Some customers with 4-6 orders (loyal / repeat buyers)
--   - Technology category has best margins
--   - Furniture margins are thin (especially Tables)
--   - Heavy discounts lead to near-zero or negative profit
--   - Q4 has more orders (seasonal bump)
--   - 3 returned orders, 2 cancelled
-- ============================================================


-- ----------------------------------------------------------------
-- CATEGORIES (15 rows)
-- ----------------------------------------------------------------
INSERT INTO categories (category_name, sub_category) VALUES
  ('Technology',      'Phones'),
  ('Technology',      'Laptops'),
  ('Technology',      'Accessories'),
  ('Technology',      'Printers'),
  ('Furniture',       'Chairs'),
  ('Furniture',       'Tables'),
  ('Furniture',       'Bookcases'),
  ('Furniture',       'Storage Units'),
  ('Office Supplies', 'Binders'),
  ('Office Supplies', 'Paper'),
  ('Office Supplies', 'Pens & Pencils'),
  ('Office Supplies', 'Labels'),
  ('Office Supplies', 'Envelopes'),
  ('Office Supplies', 'Fasteners'),
  ('Office Supplies', 'Art Supplies');


-- ----------------------------------------------------------------
-- PRODUCTS (25 rows)
-- Note: Furniture has thin margins (cost is close to price)
--       Tech accessories have the best margins
-- ----------------------------------------------------------------
INSERT INTO products (product_id, product_name, category_id, unit_price, cost_price) VALUES
  -- Phones (cat 1)
  ('P001', 'Samsung Galaxy A54',          1, 35000, 27000),
  ('P002', 'Motorola Edge 30',             1, 22000, 16500),
  ('P003', 'Realme Narzo 60',              1, 14000, 10500),
  -- Laptops (cat 2)
  ('P004', 'HP Pavilion 15',               2, 52000, 40000),
  ('P005', 'Lenovo IdeaPad Slim 3',        2, 38000, 29000),
  ('P006', 'Dell Inspiron 14',             2, 61000, 47000),
  -- Accessories (cat 3) - best margins
  ('P007', 'Logitech MX Master Mouse',     3,  4200,  2800),
  ('P008', 'TP-Link WiFi Router',          3,  2800,  1900),
  ('P009', 'Zebronics USB Hub',            3,   850,   500),
  -- Printers (cat 4)
  ('P010', 'HP LaserJet 107a',             4,  9500,  7200),
  ('P011', 'Canon PIXMA G3010',            4, 12500,  9500),
  -- Chairs (cat 5)
  ('P012', 'Green Soul Boss Chair',        5,  8500,  6000),
  ('P013', 'Durian Flexi Executive Chair', 5, 15000, 11000),
  -- Tables (cat 6) - thin margin, heavy discounts hurt
  ('P014', 'Wakefit Study Table',          6,  5200,  4400),
  ('P015', 'Nilkamal Center Table',        6,  3800,  3300),
  -- Bookcases (cat 7)
  ('P016', 'Pepperfry 5-Shelf Bookcase',   7,  4500,  3700),
  -- Storage (cat 8)
  ('P017', 'Godrej Slimline Cabinet',      8, 18000, 13500),
  -- Office Supplies (cats 9-15) - small prices, decent margins
  ('P018', 'Navneet A4 Binders (10-pack)', 9,   450,   280),
  ('P019', 'JK Copier Paper 500 Sheets',  10,   320,   210),
  ('P020', 'Cello Butterflow Pens 20-pk', 11,   180,   100),
  ('P021', 'Avery Address Labels 100-pk', 12,   250,   160),
  ('P022', 'Staples Kraft Envelopes',     13,   120,    70),
  ('P023', 'Kangaro Stapler Set',         14,   680,   420),
  ('P024', 'Faber-Castell Colour Set',    15,   750,   480),
  ('P025', 'Camlin Geometry Box',         15,   220,   130);


-- ----------------------------------------------------------------
-- CUSTOMERS (30 rows) - spread across India's four regions
-- ----------------------------------------------------------------
INSERT INTO customers VALUES
  ('C001','Rajesh Kumar',    'rajesh.k@gmail.com',     'Mumbai',          'Maharashtra',   'West',  'Consumer'),
  ('C002','Priya Sharma',    'priya.sh@yahoo.com',     'Delhi',           'Delhi',          'North', 'Corporate'),
  ('C003','Ankit Mehta',     'ankitmehta@outlook.com', 'Ahmedabad',       'Gujarat',        'West',  'Consumer'),
  ('C004','Sunita Patel',    'sunita.p@gmail.com',     'Surat',           'Gujarat',        'West',  'Home Office'),
  ('C005','Vikram Singh',    'vikrams@gmail.com',       'Jaipur',          'Rajasthan',      'North', 'Consumer'),
  ('C006','Deepa Nair',      'deepa.nair@gmail.com',   'Kochi',           'Kerala',         'South', 'Corporate'),
  ('C007','Ramesh Iyer',     'ramesh.i@hotmail.com',   'Chennai',         'Tamil Nadu',     'South', 'Consumer'),
  ('C008','Sneha Joshi',     'sneha.j@gmail.com',      'Pune',            'Maharashtra',    'West',  'Home Office'),
  ('C009','Arun Mishra',     'arun.m@gmail.com',       'Lucknow',         'Uttar Pradesh',  'North', 'Consumer'),
  ('C010','Kavita Reddy',    'kavita.r@gmail.com',     'Hyderabad',       'Telangana',      'South', 'Corporate'),
  ('C011','Mohit Gupta',     'mohit.g@outlook.com',    'Kolkata',         'West Bengal',    'East',  'Consumer'),
  ('C012','Asha Tiwari',     'asha.t@gmail.com',       'Bhopal',          'Madhya Pradesh', 'North', 'Home Office'),
  ('C013','Suresh Rao',      'suresh.rao@gmail.com',   'Bengaluru',       'Karnataka',      'South', 'Corporate'),
  ('C014','Meena Verma',     'meena.v@yahoo.com',      'Chandigarh',      'Punjab',         'North', 'Consumer'),
  ('C015','Nikhil Jain',     'nikhil.j@gmail.com',     'Indore',          'Madhya Pradesh', 'North', 'Consumer'),
  ('C016','Pooja Sinha',     'pooja.s@gmail.com',      'Patna',           'Bihar',          'East',  'Home Office'),
  ('C017','Girish Nayak',    'girish.n@gmail.com',     'Bhubaneswar',     'Odisha',         'East',  'Consumer'),
  ('C018','Lakshmi Menon',   'lakshmi.m@gmail.com',    'Coimbatore',      'Tamil Nadu',     'South', 'Corporate'),
  ('C019','Ajay Bhatt',      'ajay.b@gmail.com',       'Dehradun',        'Uttarakhand',    'North', 'Consumer'),
  ('C020','Ritika Malhotra', 'ritika.m@outlook.com',   'Noida',           'Uttar Pradesh',  'North', 'Corporate'),
  ('C021','Sandeep Kumar',   'sandeep.k@gmail.com',    'Gurgaon',         'Haryana',        'North', 'Corporate'),
  ('C022','Bhavna Shah',     'bhavna.s@gmail.com',     'Vadodara',        'Gujarat',        'West',  'Home Office'),
  ('C023','Praveen Pillai',  'praveen.p@gmail.com',    'Thiruvananthapuram','Kerala',       'South', 'Consumer'),
  ('C024','Shweta Saxena',   'shweta.sx@gmail.com',    'Agra',            'Uttar Pradesh',  'North', 'Consumer'),
  ('C025','Dinesh Choudhary','dinesh.c@gmail.com',     'Jodhpur',         'Rajasthan',      'North', 'Consumer'),
  ('C026','Anjali Desai',    'anjali.d@gmail.com',     'Nashik',          'Maharashtra',    'West',  'Home Office'),
  ('C027','Rohit Bansal',    'rohit.b@gmail.com',      'Amritsar',        'Punjab',         'North', 'Consumer'),
  ('C028','Neha Kulkarni',   'neha.k@gmail.com',       'Nagpur',          'Maharashtra',    'West',  'Corporate'),
  ('C029','Tarun Ghosh',     'tarun.g@gmail.com',      'Asansol',         'West Bengal',    'East',  'Consumer'),
  ('C030','Preeti Arora',    'preeti.a@outlook.com',   'Ludhiana',        'Punjab',         'North', 'Corporate');


-- ----------------------------------------------------------------
-- ORDERS (65 rows, 2022-2023)
-- Some customers repeat (C001=6x, C002=5x, C013=5x)
-- A few returns and cancellations included
-- ----------------------------------------------------------------
INSERT INTO orders (order_id, customer_id, order_date, ship_date, ship_mode, order_status) VALUES
  ('ORD-001','C001','2022-01-12','2022-01-15','Standard',    'Delivered'),
  ('ORD-002','C002','2022-01-18','2022-01-19','First Class', 'Delivered'),
  ('ORD-003','C003','2022-02-05','2022-02-09','Standard',    'Delivered'),
  ('ORD-004','C007','2022-02-14','2022-02-17','Standard',    'Delivered'),
  ('ORD-005','C010','2022-02-28','2022-03-03','Second Class','Delivered'),
  ('ORD-006','C013','2022-03-11','2022-03-12','Same Day',    'Delivered'),
  ('ORD-007','C004','2022-03-22','2022-03-26','Standard',    'Returned'),
  ('ORD-008','C008','2022-04-03','2022-04-07','Standard',    'Delivered'),
  ('ORD-009','C011','2022-04-15','2022-04-18','Second Class','Delivered'),
  ('ORD-010','C005','2022-04-27','2022-05-01','Standard',    'Delivered'),
  ('ORD-011','C002','2022-05-09','2022-05-10','First Class', 'Delivered'),
  ('ORD-012','C015','2022-05-20','2022-05-24','Standard',    'Delivered'),
  ('ORD-013','C006','2022-06-02','2022-06-06','Standard',    'Delivered'),
  ('ORD-014','C018','2022-06-14','2022-06-15','First Class', 'Delivered'),
  ('ORD-015','C020','2022-06-25','2022-06-29','Standard',    'Cancelled'),
  ('ORD-016','C001','2022-07-08','2022-07-12','Standard',    'Delivered'),
  ('ORD-017','C009','2022-07-19','2022-07-22','Second Class','Delivered'),
  ('ORD-018','C013','2022-07-30','2022-07-31','Same Day',    'Delivered'),
  ('ORD-019','C021','2022-08-11','2022-08-15','Standard',    'Delivered'),
  ('ORD-020','C016','2022-08-22','2022-08-26','Standard',    'Delivered'),
  ('ORD-021','C003','2022-09-04','2022-09-08','Standard',    'Delivered'),
  ('ORD-022','C007','2022-09-15','2022-09-17','Second Class','Delivered'),
  ('ORD-023','C012','2022-09-26','2022-09-30','Standard',    'Delivered'),
  ('ORD-024','C010','2022-10-07','2022-10-08','First Class', 'Delivered'),
  ('ORD-025','C022','2022-10-18','2022-10-22','Standard',    'Delivered'),
  ('ORD-026','C002','2022-10-29','2022-10-30','Same Day',    'Delivered'),
  ('ORD-027','C017','2022-11-09','2022-11-13','Standard',    'Delivered'),
  ('ORD-028','C008','2022-11-14','2022-11-15','First Class', 'Delivered'),
  ('ORD-029','C001','2022-11-25','2022-11-28','Standard',    'Delivered'),
  ('ORD-030','C013','2022-12-05','2022-12-06','First Class', 'Delivered'),
  ('ORD-031','C005','2022-12-16','2022-12-20','Standard',    'Delivered'),
  ('ORD-032','C020','2022-12-27','2022-12-29','Second Class','Delivered'),
  ('ORD-033','C023','2023-01-10','2023-01-14','Standard',    'Delivered'),
  ('ORD-034','C014','2023-01-21','2023-01-23','Second Class','Delivered'),
  ('ORD-035','C019','2023-02-04','2023-02-08','Standard',    'Delivered'),
  ('ORD-036','C002','2023-02-15','2023-02-16','First Class', 'Delivered'),
  ('ORD-037','C006','2023-02-26','2023-03-02','Standard',    'Delivered'),
  ('ORD-038','C010','2023-03-09','2023-03-11','Second Class','Delivered'),
  ('ORD-039','C024','2023-03-20','2023-03-24','Standard',    'Returned'),
  ('ORD-040','C025','2023-04-01','2023-04-05','Standard',    'Delivered'),
  ('ORD-041','C013','2023-04-12','2023-04-13','Same Day',    'Delivered'),
  ('ORD-042','C001','2023-04-23','2023-04-27','Standard',    'Delivered'),
  ('ORD-043','C026','2023-05-05','2023-05-09','Standard',    'Delivered'),
  ('ORD-044','C027','2023-05-16','2023-05-18','Second Class','Delivered'),
  ('ORD-045','C021','2023-05-27','2023-05-28','First Class', 'Delivered'),
  ('ORD-046','C003','2023-06-08','2023-06-12','Standard',    'Delivered'),
  ('ORD-047','C028','2023-06-19','2023-06-22','Second Class','Delivered'),
  ('ORD-048','C008','2023-07-01','2023-07-02','Same Day',    'Delivered'),
  ('ORD-049','C029','2023-07-12','2023-07-16','Standard',    'Cancelled'),
  ('ORD-050','C018','2023-07-23','2023-07-25','Second Class','Delivered'),
  ('ORD-051','C007','2023-08-03','2023-08-07','Standard',    'Delivered'),
  ('ORD-052','C030','2023-08-14','2023-08-16','First Class', 'Delivered'),
  ('ORD-053','C002','2023-08-25','2023-08-26','Same Day',    'Delivered'),
  ('ORD-054','C011','2023-09-06','2023-09-10','Standard',    'Delivered'),
  ('ORD-055','C013','2023-09-17','2023-09-18','First Class', 'Delivered'),
  ('ORD-056','C015','2023-09-28','2023-10-02','Standard',    'Delivered'),
  ('ORD-057','C001','2023-10-09','2023-10-13','Standard',    'Delivered'),
  ('ORD-058','C020','2023-10-20','2023-10-22','Second Class','Delivered'),
  ('ORD-059','C022','2023-11-01','2023-11-03','First Class', 'Delivered'),
  ('ORD-060','C006','2023-11-12','2023-11-16','Standard',    'Delivered'),
  ('ORD-061','C010','2023-11-23','2023-11-25','Second Class','Delivered'),
  ('ORD-062','C004','2023-11-30','2023-12-03','Standard',    'Delivered'),
  ('ORD-063','C016','2023-12-06','2023-12-08','First Class', 'Delivered'),
  ('ORD-064','C001','2023-12-18','2023-12-20','Second Class','Delivered'),
  ('ORD-065','C013','2023-12-28', NULL,        NULL,         'Pending');


-- ----------------------------------------------------------------
-- ORDER_ITEMS (~130 rows)
-- Furniture gets heavier discounts (realistic)
-- Tech has lower discounts
-- ----------------------------------------------------------------
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
  ('ORD-001','P001',1,35000,0.00),
  ('ORD-001','P007',1, 4200,0.00),
  ('ORD-002','P004',1,52000,0.05),
  ('ORD-002','P009',2,  850,0.00),
  ('ORD-003','P019',5,  320,0.00),
  ('ORD-003','P020',3,  180,0.00),
  ('ORD-004','P012',1, 8500,0.10),
  ('ORD-004','P018',2,  450,0.00),
  ('ORD-005','P010',1, 9500,0.00),
  ('ORD-005','P008',1, 2800,0.00),
  ('ORD-006','P005',1,38000,0.05),
  ('ORD-006','P007',1, 4200,0.00),
  ('ORD-007','P014',1, 5200,0.20),
  ('ORD-007','P015',1, 3800,0.20),
  ('ORD-008','P002',1,22000,0.00),
  ('ORD-008','P023',1,  680,0.00),
  ('ORD-009','P003',1,14000,0.00),
  ('ORD-009','P021',3,  250,0.10),
  ('ORD-010','P016',1, 4500,0.15),
  ('ORD-010','P019',4,  320,0.00),
  ('ORD-011','P006',1,61000,0.05),
  ('ORD-011','P008',1, 2800,0.00),
  ('ORD-012','P012',2, 8500,0.10),
  ('ORD-013','P011',1,12500,0.00),
  ('ORD-013','P009',3,  850,0.00),
  ('ORD-014','P005',1,38000,0.08),
  ('ORD-014','P007',2, 4200,0.05),
  ('ORD-015','P017',1,18000,0.20),
  ('ORD-016','P001',1,35000,0.05),
  ('ORD-016','P022',5,  120,0.00),
  ('ORD-017','P013',1,15000,0.15),
  ('ORD-017','P018',3,  450,0.00),
  ('ORD-018','P004',1,52000,0.00),
  ('ORD-018','P009',2,  850,0.00),
  ('ORD-019','P006',1,61000,0.10),
  ('ORD-019','P023',2,  680,0.00),
  ('ORD-020','P003',2,14000,0.00),
  ('ORD-020','P024',1,  750,0.00),
  ('ORD-021','P019',10, 320,0.05),
  ('ORD-021','P020',5,  180,0.00),
  ('ORD-022','P002',1,22000,0.05),
  ('ORD-022','P021',2,  250,0.00),
  ('ORD-023','P025',3,  220,0.00),
  ('ORD-023','P022',10, 120,0.00),
  ('ORD-024','P010',2, 9500,0.05),
  ('ORD-024','P008',2, 2800,0.00),
  ('ORD-025','P014',2, 5200,0.20),
  ('ORD-025','P018',4,  450,0.00),
  ('ORD-026','P005',1,38000,0.10),
  ('ORD-026','P007',1, 4200,0.00),
  ('ORD-027','P003',1,14000,0.00),
  ('ORD-027','P025',2,  220,0.00),
  ('ORD-028','P001',1,35000,0.00),
  ('ORD-028','P009',2,  850,0.00),
  ('ORD-029','P013',1,15000,0.10),
  ('ORD-029','P019',3,  320,0.00),
  ('ORD-030','P006',1,61000,0.05),
  ('ORD-030','P007',2, 4200,0.05),
  ('ORD-031','P016',1, 4500,0.20),
  ('ORD-031','P020',4,  180,0.00),
  ('ORD-032','P004',1,52000,0.05),
  ('ORD-032','P008',1, 2800,0.00),
  ('ORD-033','P002',1,22000,0.05),
  ('ORD-033','P023',1,  680,0.00),
  ('ORD-034','P012',1, 8500,0.10),
  ('ORD-034','P021',2,  250,0.00),
  ('ORD-035','P017',1,18000,0.15),
  ('ORD-035','P019',5,  320,0.00),
  ('ORD-036','P006',1,61000,0.08),
  ('ORD-036','P009',3,  850,0.00),
  ('ORD-037','P011',1,12500,0.05),
  ('ORD-037','P018',2,  450,0.00),
  ('ORD-038','P010',1, 9500,0.00),
  ('ORD-038','P007',2, 4200,0.05),
  ('ORD-039','P015',2, 3800,0.20),
  ('ORD-039','P016',1, 4500,0.20),
  ('ORD-040','P003',1,14000,0.00),
  ('ORD-040','P022',5,  120,0.00),
  ('ORD-041','P004',1,52000,0.05),
  ('ORD-041','P008',1, 2800,0.00),
  ('ORD-042','P001',1,35000,0.00),
  ('ORD-042','P007',1, 4200,0.00),
  ('ORD-043','P013',1,15000,0.10),
  ('ORD-043','P019',6,  320,0.00),
  ('ORD-044','P014',1, 5200,0.20),
  ('ORD-044','P025',2,  220,0.00),
  ('ORD-045','P005',1,38000,0.10),
  ('ORD-045','P023',2,  680,0.00),
  ('ORD-046','P019',8,  320,0.05),
  ('ORD-046','P020',4,  180,0.00),
  ('ORD-047','P002',1,22000,0.00),
  ('ORD-047','P021',3,  250,0.00),
  ('ORD-048','P001',1,35000,0.05),
  ('ORD-048','P009',2,  850,0.00),
  ('ORD-049','P006',1,61000,0.10),
  ('ORD-050','P005',1,38000,0.05),
  ('ORD-050','P007',1, 4200,0.00),
  ('ORD-051','P012',2, 8500,0.10),
  ('ORD-051','P018',2,  450,0.00),
  ('ORD-052','P004',1,52000,0.05),
  ('ORD-052','P009',2,  850,0.00),
  ('ORD-053','P006',1,61000,0.00),
  ('ORD-053','P008',1, 2800,0.00),
  ('ORD-054','P003',2,14000,0.05),
  ('ORD-054','P022',4,  120,0.00),
  ('ORD-055','P005',1,38000,0.10),
  ('ORD-055','P007',2, 4200,0.05),
  ('ORD-056','P016',2, 4500,0.15),
  ('ORD-056','P019',5,  320,0.00),
  ('ORD-057','P001',1,35000,0.00),
  ('ORD-057','P024',1,  750,0.00),
  ('ORD-058','P004',1,52000,0.08),
  ('ORD-058','P009',3,  850,0.00),
  ('ORD-059','P002',1,22000,0.05),
  ('ORD-059','P021',4,  250,0.10),
  ('ORD-060','P011',1,12500,0.00),
  ('ORD-060','P018',3,  450,0.00),
  ('ORD-061','P010',1, 9500,0.05),
  ('ORD-061','P023',2,  680,0.00),
  ('ORD-062','P012',1, 8500,0.10),
  ('ORD-062','P020',3,  180,0.00),
  ('ORD-063','P017',1,18000,0.10),
  ('ORD-063','P025',2,  220,0.00),
  ('ORD-064','P001',1,35000,0.05),
  ('ORD-064','P007',2, 4200,0.00),
  ('ORD-065','P005',1,38000,0.00);
