# 🚀 Complete Setup Guide - Inventory Management System

## 📌 STEP-BY-STEP INSTRUCTIONS

### STEP 1: Update Supabase Database

Kailangan mo mag-create sang bag-o nga table sa imo Supabase account.

1. **Login to Supabase**
   - Go to: https://supabase.com
   - Login with your account

2. **Open SQL Editor**
   - Click sa imo project
   - Sa left sidebar, click "SQL Editor"
   - Click "New Query"

3. **Delete Old Table (if exists)**
   ```sql
   DROP TABLE IF EXISTS tasks;
   ```

4. **Create New Inventory Table**
   ```sql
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

   -- Enable Row Level Security
   ALTER TABLE inventory_items ENABLE ROW LEVEL SECURITY;

   -- Allow all operations
   CREATE POLICY "Allow all operations" ON inventory_items 
   FOR ALL USING (true);
   ```

5. **Click "Run" button** (or press F5)

---

### STEP 2: Update Supabase Credentials

Kailangan mo i-update ang imo Supabase credentials sa code.

1. **Get Your Credentials**
   - Sa Supabase dashboard, click "Settings" (gear icon)
   - Click "API"
   - Copy ang:
     - **Project URL** (example: https://xxxxx.supabase.co)
     - **anon/public key** (long string)

2. **Update Config File**
   - Open: `lib/config/supabase_config.dart`
   - Replace with YOUR credentials:

   ```dart
   class SupabaseConfig {
     static const String supabaseUrl = 'YOUR_PROJECT_URL_HERE';
     static const String supabaseAnonKey = 'YOUR_ANON_KEY_HERE';
   }
   ```

---

### STEP 3: Install Dependencies

Open terminal sa imo project folder and run:

```bash
flutter pub get
```

---

### STEP 4: Run the App

**For Web:**
```bash
flutter run -d chrome
```

**For Android:**
```bash
flutter run
```

**For Windows Desktop:**
```bash
flutter run -d windows
```

---

### STEP 5: Deploy to Netlify

1. **Build Web Version**
   ```bash
   flutter build web
   ```

2. **Login to Netlify**
   - Go to: https://netlify.com
   - Login with your account

3. **Deploy**
   - Click "Add new site"
   - Click "Deploy manually"
   - Drag and drop ang `build/web` folder
   - Wait for deployment (1-2 minutes)
   - Done! You'll get a live URL

4. **Optional: Custom Domain**
   - Click "Domain settings"
   - Click "Add custom domain"
   - Follow instructions

---

## 🎨 What Changed?

### Old (Task Manager) → New (Inventory System)

| Feature | Old | New |
|---------|-----|-----|
| **Model** | Task | InventoryItem |
| **Fields** | title, description, due_date, is_completed | item_name, quantity, unit_price, supplier |
| **Categories** | Work, Personal, Study | Electronics, Furniture, Office Supplies |
| **Stats** | Total, Completed, Pending | Total Items, Quantity, Value, Low Stock |
| **Actions** | Mark Complete | Update Quantity |
| **Theme Color** | Indigo (#6366F1) | Green (#059669) |

---

## 📊 Features Overview

### Dashboard Statistics
- **Total Items** - Count of unique inventory items
- **Total Quantity** - Sum of all quantities
- **Total Value** - Calculated as (quantity × unit_price)
- **Low Stock** - Items with quantity < 10

### Item Management
- **Add Item** - Create new inventory item
- **Edit Item** - Update item details
- **Delete Item** - Remove item (with confirmation)
- **Update Quantity** - Quick quantity adjustment

### Categories
- Electronics (Blue)
- Furniture (Purple)
- Office Supplies (Orange)
- Food & Beverage (Green)
- Clothing (Pink)
- Other (Gray)

### Responsive Design
- **Mobile** (< 600px) - 1 column
- **Tablet** (600-1200px) - 2 columns
- **Desktop** (> 1200px) - 3 columns

---

## 🔧 Troubleshooting

### Problem: "Failed to fetch inventory items"
**Solution:** Check if:
- Supabase credentials are correct
- Table `inventory_items` exists
- Internet connection is working

### Problem: Build errors
**Solution:**
```bash
flutter clean
flutter pub get
flutter run
```

### Problem: Web deployment not working
**Solution:**
- Make sure you built with: `flutter build web`
- Upload the entire `build/web` folder
- Check if all files are uploaded

---

## 📱 Testing the App

1. **Add Sample Items**
   - Click "Add Item" button
   - Fill in details
   - Click "Add Item"

2. **Test Categories**
   - Add items with different categories
   - Use category filter chips

3. **Test Quantity Update**
   - Click "Update Qty" button on any card
   - Change quantity
   - Check if stats update

4. **Test Edit/Delete**
   - Swipe left on any card
   - Try Edit and Delete actions

---

## 🎯 Next Steps (Optional Enhancements)

1. **Add Authentication**
   - Enable Supabase Auth
   - Add login/signup screens
   - Update RLS policies

2. **Add Search**
   - Search by item name
   - Filter by price range

3. **Add Reports**
   - Export to CSV/PDF
   - Generate inventory reports

4. **Add Barcode Scanner**
   - Use camera to scan barcodes
   - Quick item lookup

---

## 💡 Tips

- **Low Stock Alert** - Items with quantity < 10 show red warning
- **Swipe Actions** - Swipe left on cards for quick edit/delete
- **Responsive** - App adapts to any screen size
- **Real-time** - All changes sync with Supabase instantly

---

## 📞 Need Help?

If you encounter any issues:
1. Check the console for error messages
2. Verify Supabase credentials
3. Make sure database table is created correctly
4. Check internet connection

---

**Good luck boss! 🎉**
