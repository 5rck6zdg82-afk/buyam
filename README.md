# Buyam Multi-Vendor E-commerce Ecosystem (Flutter + Firebase)

Production-oriented monorepo scaffold for a complete multi-vendor marketplace:

- Customer App (Flutter mobile)
- Vendor/Seller App (Flutter mobile/tablet)
- Rider/Delivery App (Flutter mobile)
- Admin Panel (Flutter Web)
- Firebase backend (Auth, Firestore, Storage, Functions, FCM)

## 1) Step-by-step implementation roadmap

### Step 1 — Initialize workspace

```bash
# Prerequisites: Flutter stable, Dart, Firebase CLI, Node 20+, melos (optional)
flutter --version
firebase --version
npm i -g firebase-tools melos

# In this repo
flutter create apps/customer_app
flutter create apps/vendor_app
flutter create apps/rider_app
flutter create apps/admin_panel
```

### Step 2 — Configure monorepo

- Keep app-specific presentation code in each app.
- Share domain/data/services/widgets via `packages/`.
- Apply Clean Architecture in all apps:
  - `presentation/`
  - `domain/`
  - `data/`

### Step 3 — Firebase setup

```bash
firebase login
firebase projects:create buyam-prod
firebase use --add
flutterfire configure
firebase init firestore functions storage hosting
```

### Step 4 — Implement core modules

1. Authentication (email/password, Google, phone OTP).
2. Product catalog + search + filters.
3. Multi-vendor cart + checkout + payment orchestration.
4. Order lifecycle + live tracking + chat.
5. Vendor, rider and admin operational modules.

### Step 5 — Security and quality

- Firestore + Storage rules (least privilege).
- Input validation in Cloud Functions.
- Crash analytics and performance monitoring.
- Unit, widget and integration tests + CI/CD.

### Step 6 — Deploy

- Cloud Functions: `firebase deploy --only functions`
- Rules/indexes: `firebase deploy --only firestore,storage`
- Admin web: `flutter build web && firebase deploy --only hosting`
- Mobile: build and upload with Fastlane.

---

## 2) Project structure

See `docs/project_structure.md` for full layout.

## 3) Firebase design

- `docs/firebase_schema.md`
- `firebase/firestore.rules`
- `firebase/storage.rules`
- `firebase/firestore.indexes.json`

## 4) Environment

- Copy `.env.example` to app-specific env files.
- Never commit real secrets.

## 5) Testing

```bash
flutter test
dart analyze
npm --prefix functions run lint
npm --prefix functions test
```

## 6) Deployment guide

See `docs/deployment_guide.md`.
