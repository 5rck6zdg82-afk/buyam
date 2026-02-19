# Deployment Guide

## Environments

- `dev` (internal QA)
- `staging` (UAT)
- `prod` (public)

Use separate Firebase projects per environment.

## 1. Firebase setup

```bash
firebase use dev
firebase deploy --only firestore:rules,firestore:indexes,storage
firebase deploy --only functions
```

## 2. Admin panel (Flutter Web)

```bash
cd apps/admin_panel
flutter build web --release
firebase deploy --only hosting
```

## 3. Mobile apps

```bash
cd apps/customer_app && flutter build appbundle --release
cd apps/vendor_app && flutter build appbundle --release
cd apps/rider_app && flutter build appbundle --release
```

For iOS:

```bash
flutter build ipa --release
```

## 4. Operational checklist

- Enable App Check
- Configure Firebase alerts
- Set Cloud Functions min instances for critical payment endpoints
- Verify FCM delivery metrics
- Run smoke tests after deployment
