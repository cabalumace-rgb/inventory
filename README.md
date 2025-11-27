# Inventory Management System

A modern and efficient inventory management system built with Flutter and Supabase.

## ✨ Features

- ✅ **CRUD Operations** - Create, Read, Update, and Delete inventory items
- 📊 **Real-time Statistics** - Track total items, quantity, value, and low stock alerts
- 🏷️ **Category Management** - Organize items by Electronics, Furniture, Office Supplies, etc.
- 💰 **Price Tracking** - Monitor unit prices and total inventory value
- 📦 **Stock Management** - Quick quantity updates and low stock warnings
- 🎨 **Beautiful UI/UX** - Clean, modern, and responsive design
- 📱 **Responsive Layout** - Works perfectly on mobile, tablet, and desktop

## 🛠️ Tech Stack

- **Frontend:** Flutter (Web, Android, iOS, Desktop)
- **Backend:** Supabase (PostgreSQL Database)
- **State Management:** Provider
- **UI Components:** Material Design 3

## 📋 Setup Instructions

### 1. Prerequisites
- Flutter SDK (latest stable version)
- Supabase account (free tier available)

### 2. Supabase Database Setup

1. Create a new project at [supabase.com](https://supabase.com)
2. Go to **SQL Editor** and run this schema:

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

-- Allow all operations (you can add authentication later)
CREATE POLICY "Allow all operations" ON inventory_items FOR ALL USING (true);
```

3. Get your credentials from **Settings > API**:
   - Project URL
   - Anon/Public Key

### 3. Configure the App

Update `lib/config/supabase_config.dart` with your Supabase credentials:

```dart
class SupabaseConfig {
  static const String supabaseUrl = 'YOUR_SUPABASE_PROJECT_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
}
```

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Run the App

**Web:**
```bash
flutter run -d chrome
```

**Android:**
```bash
flutter run
```

**Desktop (Windows):**
```bash
flutter run -d windows
```

## 📁 Project Structure

```
lib/
├── config/              # Configuration files (Supabase)
├── models/              # Data models (InventoryItem)
├── services/            # API service layer (Supabase operations)
├── providers/           # State management (Provider)
├── screens/             # UI screens (Home, Add/Edit)
├── widgets/             # Reusable widgets (InventoryCard)
└── main.dart            # App entry point
```

## 🚀 Deployment

### Web Deployment (Netlify)

1. **Build the web app:**
   ```bash
   flutter build web
   ```

2. **Deploy to Netlify:**
   - Go to [netlify.com](https://netlify.com)
   - Sign in with your account
   - Click "Add new site" > "Deploy manually"
   - Drag and drop the `build/web` folder
   - Done! Your app is live 🎉

### Android APK

1. **Build release APK:**
   ```bash
   flutter build apk --release
   ```

2. **Find your APK:**
   - Location: `build/app/outputs/flutter-apk/app-release.apk`
   - Share or install on Android devices

## 📱 Screenshots

### Dashboard
- Real-time inventory statistics
- Category filtering
- Responsive grid layout

### Item Management
- Add/Edit items with detailed information
- Quick quantity updates
- Swipe actions for edit/delete

## 🎯 Key Features Explained

### Categories
- Electronics
- Furniture
- Office Supplies
- Food & Beverage
- Clothing
- Other

### Statistics Dashboard
- **Total Items** - Number of unique items
- **Total Quantity** - Sum of all item quantities
- **Total Value** - Calculated inventory worth
- **Low Stock** - Items with quantity < 10

### Responsive Design
- **Mobile** - Single column grid
- **Tablet** - 2 column grid
- **Desktop** - 3 column grid

## 🔐 Security Notes

The current setup uses a public policy for simplicity. For production:

1. Enable Supabase Authentication
2. Update RLS policies to check user authentication
3. Add user-specific data filtering

## 📝 License

This project is for educational purposes.

## 👥 Team

- **Your Name** - Developer
- **Team Members** - Contributors

---

Built with ❤️ using Flutter & Supabase
