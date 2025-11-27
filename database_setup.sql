-- ============================================
-- INVENTORY MANAGEMENT SYSTEM - DATABASE SETUP
-- ============================================
-- Copy and paste this entire script into Supabase SQL Editor
-- Then click "Run" to create the database table

-- Step 1: Drop old table if exists (optional)
DROP TABLE IF EXISTS tasks CASCADE;

-- Step 2: Create inventory_items table
CREATE TABLE inventory_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  item_name TEXT NOT NULL,
  description TEXT,
  category TEXT NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 0,
  unit_price DECIMAL(10,2) DEFAULT 0,
  supplier TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Step 3: Enable Row Level Security
ALTER TABLE inventory_items ENABLE ROW LEVEL SECURITY;

-- Step 4: Create policy to allow all operations
CREATE POLICY "Allow all operations" 
ON inventory_items 
FOR ALL 
USING (true);

-- Step 5: Create index for better performance
CREATE INDEX idx_inventory_category ON inventory_items(category);
CREATE INDEX idx_inventory_created_at ON inventory_items(created_at DESC);

-- Step 6: Insert sample data (optional - for testing)
INSERT INTO inventory_items (item_name, description, category, quantity, unit_price, supplier) VALUES
('Laptop Dell XPS 13', 'High-performance laptop for office work', 'Electronics', 15, 45000.00, 'Dell Philippines'),
('Office Chair Ergonomic', 'Comfortable ergonomic office chair', 'Furniture', 25, 8500.00, 'Office Depot'),
('Printer HP LaserJet', 'Black and white laser printer', 'Electronics', 8, 12000.00, 'HP Store'),
('Ballpen Box (50pcs)', 'Blue ink ballpoint pens', 'Office Supplies', 100, 250.00, 'National Bookstore'),
('Coffee Beans 1kg', 'Premium arabica coffee beans', 'Food & Beverage', 5, 850.00, 'Starbucks'),
('T-Shirt Plain White', 'Cotton plain white t-shirt', 'Clothing', 50, 299.00, 'Uniqlo'),
('Whiteboard Marker Set', 'Set of 4 colored markers', 'Office Supplies', 30, 180.00, 'National Bookstore'),
('Monitor 24 inch', 'Full HD LED monitor', 'Electronics', 12, 6500.00, 'Samsung Store');

-- Success! Your database is ready to use.
-- Now update your lib/config/supabase_config.dart with your credentials.
