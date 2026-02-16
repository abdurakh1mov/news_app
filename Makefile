# O'zgaruvchilar
FLUTTER=flutter
RUNNER=$(FLUTTER) pub run build_runner

# === Asosiy Buyruqlar ===

# Loyihani tozalash va paketlarni yangilash
clean:
	@echo "🧹 Loyiha tozalanmoqda..."
	$(FLUTTER) clean
	$(FLUTTER) pub get

# Code Generation (Clean Arch uchun eng muhimi!)
# Freezed, JSON Serializable, Injectable larni generatsiya qiladi
gen:
	@echo "🏗️ Kod generatsiya qilinmoqda..."
	$(RUNNER) build --delete-conflicting-outputs

# Watch (O'zgarishlarni kuzatib turish uchun)
watch:
	@echo "👀 Kod o'zgarishlari kuzatilmoqda..."
	$(RUNNER) watch --delete-conflicting-outputs

# === Run (Ishga tushirish) ===

# Development muhitida yurgizish
dev:
	@echo "🚀 Development versiya ishga tushmoqda..."
	$(FLUTTER) run --flavor dev -t lib/main_dev.dart

# Production muhitida yurgizish
prod:
	@echo "🚀 Production versiya ishga tushmoqda..."
	$(FLUTTER) run --flavor prod -t lib/main_prod.dart

# === Build (Fayl yasash) ===

# APK yasash (Dev)
apk_dev:
	@echo "📦 Dev APK yasalmoqda..."
	$(FLUTTER) build apk --flavor dev -t lib/main_dev.dart

# AppBundle yasash (Prod - Play Store uchun)
aab:
	@echo "📦 Production AppBundle yasalmoqda..."
	$(FLUTTER) build appbundle --flavor prod -t lib/main_prod.dart