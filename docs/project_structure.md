# Full Flutter Project Structure

```text
buyam/
├── apps/
│   ├── customer_app/
│   │   └── lib/src/
│   │       ├── core/
│   │       └── features/
│   │           ├── auth/
│   │           ├── home/
│   │           ├── catalog/
│   │           ├── cart/
│   │           ├── checkout/
│   │           ├── orders/
│   │           ├── wishlist/
│   │           ├── chat/
│   │           └── profile/
│   ├── vendor_app/
│   │   └── lib/src/features/
│   │       ├── onboarding/
│   │       ├── dashboard/
│   │       ├── products/
│   │       ├── orders/
│   │       └── chat/
│   ├── rider_app/
│   │   └── lib/src/features/
│   │       ├── onboarding/
│   │       ├── availability/
│   │       ├── deliveries/
│   │       ├── navigation/
│   │       └── earnings/
│   └── admin_panel/
│       └── lib/src/features/
│           ├── auth/
│           ├── dashboard/
│           ├── users/
│           ├── vendors/
│           ├── products/
│           ├── orders/
│           ├── promotions/
│           └── delivery/
├── packages/
│   ├── app_core/
│   │   └── lib/src/
│   │       ├── domain/
│   │       ├── data/
│   │       ├── usecases/
│   │       └── utils/
│   ├── firebase_services/
│   │   └── lib/src/
│   │       ├── auth/
│   │       ├── firestore/
│   │       ├── messaging/
│   │       └── storage/
│   └── shared_ui/
│       └── lib/src/
│           ├── theme/
│           ├── widgets/
│           └── layouts/
├── firebase/
│   ├── firestore.rules
│   ├── firestore.indexes.json
│   └── storage.rules
├── functions/
│   ├── package.json
│   ├── tsconfig.json
│   └── src/index.ts
├── docs/
│   ├── project_structure.md
│   ├── firebase_schema.md
│   └── deployment_guide.md
└── .env.example
```

This repository includes production-ready scaffolding and starter implementations for all required modules.
