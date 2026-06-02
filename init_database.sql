CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  category_id INT REFERENCES categories(id),
  price DECIMAL(10, 2) NOT NULL,
  discount_percent INT
);

INSERT INTO categories (name) VALUES
  ('Electronics'),
  ('Books'),
  ('Home and Kitchen');

INSERT INTO products (name, category_id, price, discount_percent) VALUES
  ('Laptop', 1, 1200.00, 10),
  ('Smartphone', 1, 800.00, 15),
  ('Headphones', 1, 150.00, -5),
  ('E-book Reader', 2, 90.00, 110),
  ('Cookbook', 2, 25.00, NULL),
  ('Blender', 3, 60.00, 20),
  ('Vacuum Cleaner', 3, 200.00, 0),
  ('Gaming Console', 1, 500.00, 150),
  ('Desk Lamp', 3, 30.00, -10),
  ('Notebook', 2, 5.00, NULL);
