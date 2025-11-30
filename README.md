# 🍕 Food Delivery App

System zamawiania jedzenia online

## 📋 O projekcie

**Stack technologiczny:**
- **Backend:** NestJS 10 + TypeScript + PostgreSQL
- **Frontend:** Flutter 3.x (Dart)
- **Baza danych:** PostgreSQL 14+ (funkcje, triggery, walidacje)

**Funkcjonalności:**
- Przeglądanie restauracji i menu
- Filtrowanie po typie kuchni
- Koszyk z automatycznym przeliczaniem
- Składanie zamówień przez API
- Historia zamówień

---

## 🚀 Instalacja

### Wymagania:
- PostgreSQL 14+
- Node.js 20+ & npm
- Flutter 3.x
- Android Emulator / iOS Simulator

### 1. Baza danych
```bash
cd database
psql -U postgres -d food_delivery -f create_database.sql
```

### 2. Backend
```bash
cd backend-api
npm install
cp .env.example .env
nano .env  # Ustaw DB_PASSWORD
npm run start:dev
```

**Sprawdź:** http://localhost:3000/api/docs

### 3. Flutter
```bash
cd mobile-app
flutter pub get
flutter run
```

**UWAGA:** W emulatorze Android zmień `baseUrl` w `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'http://10.0.2.2:3000/api';
```

---

## 🧪 Testowanie

### Backend API:
```bash
cd backend-api
chmod +x test-api.sh
./test-api.sh
```

### Swagger UI:
http://localhost:3000/api/docs

### Weryfikacja w bazie:
```bash
sudo -u postgres psql -d food_delivery -c "SELECT * FROM food_app.food_order ORDER BY order_id DESC LIMIT 5;"
```

---

## 📁 Struktura projektu
```
food_delivery_project/
├── database/
│   └── create_database.sql      # Schema + dane testowe
├── backend-api/
│   ├── src/
│   │   ├── restaurants/         # Moduł restauracji
│   │   ├── menu/                # Moduł menu
│   │   ├── orders/              # Moduł zamówień
│   │   ├── app.module.ts
│   │   └── main.ts
│   ├── package.json
│   └── .env.example
└── mobile-app/
    ├── lib/
    │   ├── screens/             # 8 ekranów UI
    │   ├── services/            # API client
    │   ├── providers/           # State management
    │   └── main.dart
    └── pubspec.yaml
```

---

## 🔗 API Endpoints

| Endpoint | Metoda | Opis |
|----------|--------|------|
| `/api/restaurants` | GET | Lista restauracji |
| `/api/restaurants?cuisine=X` | GET | Filtrowanie |
| `/api/menu/restaurant/:id` | GET | Menu restauracji |
| `/api/orders` | POST | Złóż zamówienie |
| `/api/orders/history/:customerId` | GET | Historia |
| `/api/orders/:id` | GET | Szczegóły |

---

## 📊 Status projektu

**Wersja:** 0.7 MVP  
**Ukończone:** 70%

### ✅ Zaimplementowane:
- Backend REST API (Swagger docs)
- Flutter UI (5/8 ekranów funkcjonalnych)
- Integracja z PostgreSQL (`f_zloz_zamowienie`)
- Provider state management
- Flow: Restauracje → Menu → Koszyk → Zamówienie → Historia

### 🚧 W trakcie:
- AddressScreen (wybór adresu)
- PaymentScreen (wybór płatności)
- RatingScreen (oceny)
- Testy zautomatyzowane

---

## 🐛 Znane problemy

1. Hardcoded wartości (customer_id=1, address_id=1)
2. Brak pełnego flow Address → Payment
3. Backend tylko lokalnie (brak deploymentu)

---

## 📝 Dokumentacja

- **Diagramy:** `/docs/diagrams/`
- **Mockupy:** `/docs/mockups/`
- **API:** http://localhost:3000/api/docs (Swagger)

---

## 👥 Autorzy

Projekt studencki - Bazy Danych

---

## 📄 Licencja

MIT
