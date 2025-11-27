# ⚡ QUICK START - 5 Minutes Setup

## Para sa mga nag-madali! 😅

### 1️⃣ Download ang Code
```bash
git clone <repo-url>
cd inventory_management
```

### 2️⃣ Install
```bash
flutter pub get
```

### 3️⃣ Setup Database
- Go to: https://supabase.com
- Create project
- SQL Editor > Run `database_setup.sql`
- Copy URL + API Key

### 4️⃣ Update Credentials
Edit `lib/config/supabase_config.dart`:
```dart
static const String supabaseUrl = 'YOUR_URL_HERE';
static const String supabaseAnonKey = 'YOUR_KEY_HERE';
```

### 5️⃣ Run!
```bash
flutter run -d chrome
```

---

## 🚀 Deploy to Netlify

```bash
flutter build web
```

Then drag `build/web` folder to https://netlify.com

**DONE!** 🎉

---

## ❌ Wala Flutter?

**Ask me for the built version!** Then:
1. Get `build/web` folder from me
2. Upload to Netlify
3. Setup your own Supabase
4. Done!

---

## 🆘 Problems?

**Common Issues:**

**"Failed to fetch items"**
- Check Supabase credentials
- Check if database table exists

**"Build error"**
- Run: `flutter clean`
- Run: `flutter pub get`
- Try again

**"Can't run flutter"**
- Install Flutter SDK first
- Add to PATH

---

**Need help? Message me!** 📱
