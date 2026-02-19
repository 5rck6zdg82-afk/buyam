# Firebase Schema Design (Firestore)

## Top-level collections

- `users/{userId}`
  - `role`: customer | vendor | rider | admin
  - `displayName`, `email`, `phone`, `photoUrl`, `status`
  - `defaultAddressId`, `createdAt`, `updatedAt`

- `vendors/{vendorId}`
  - `ownerUserId`, `storeName`, `description`, `verified`
  - `commissionPercent`, `subscriptionPlan`, `rating`, `location`

- `riders/{riderId}`
  - `userId`, `verified`, `isOnline`, `currentLocation`, `zoneIds`

- `products/{productId}`
  - `vendorId`, `name`, `description`, `categoryId`
  - `price`, `discountPercent`, `stock`, `status`
  - `media[]`, `variants[]`, `ratingAvg`, `ratingCount`, `isFeatured`

- `carts/{userId}/items/{productId}`
  - `vendorId`, `quantity`, `priceSnapshot`, `updatedAt`

- `orders/{orderId}`
  - `customerId`, `vendorIds[]`, `riderId`
  - `items[]`, `subtotal`, `deliveryFee`, `discount`, `total`
  - `paymentMethod`, `paymentStatus`, `status`
  - `timeline[]`, `deliveryAddress`, `createdAt`

- `chats/{chatId}`
  - `participants[]`, `orderId`, `lastMessage`, `updatedAt`
  - subcollection: `messages/{messageId}`

- `reviews/{reviewId}`
  - `productId`, `userId`, `rating`, `comment`, `photos[]`, `helpfulCount`

- `promotions/{promoId}`
  - `type`: coupon | flash_sale | featured | ads
  - `scope`, `startAt`, `endAt`, `isActive`

## Payment records

- `payments/{paymentId}`
  - `orderId`, `provider` (stripe/paypal/momo), `amount`, `currency`, `status`

## Analytics aggregates

- `analytics/daily_{YYYYMMDD}`
- `vendor_analytics/{vendorId}/daily/{YYYYMMDD}`

## Notes

- Use Cloud Functions to write protected financial fields.
- Keep denormalized read models for dashboard performance.
- Configure TTL for ephemeral tracking events.
