# M Junaid And Bros – Flutter starter

This is a runnable **frontend prototype**, not a production-ready store yet.

## Included
- Green/white grocery storefront
- Search and category filters
- Sample grocery products and editable sample prices in `lib/main.dart`
- Cart quantity controls
- Checkout form
- Payment method selector (COD, JazzCash, Easypaisa, Bank Transfer)
- Proposed delivery pricing rule:
  - Base Rs. 200 + Rs. 100/km
  - Minimum Rs. 100
  - Free delivery when subtotal is **above** Rs. 10,000

## Important limitations
- Product names/prices are placeholders. Replace them with your actual catalogue.
- Distance is manually entered in this prototype. Live road-distance pricing needs a maps/routing API and a secured backend.
- Google sign-in, online payment collection, order storage, notifications, admin dashboard, inventory sync, and real order submission are not connected.
- Do not collect real customer payments or orders with this prototype.

## Run
Install Flutter SDK, then from this folder:
```bash
flutter pub get
flutter run
```

For Android:
```bash
flutter build apk --release
```

For iOS, build on macOS with Xcode:
```bash
flutter build ios --release
```

## Production work still required
1. Firebase project + authentication (Google sign-in)
2. Firestore or another backend with security rules
3. Admin dashboard and inventory/order management
4. Google Maps Routes/Distance Matrix integration
5. JazzCash/Easypaisa merchant gateway integration and bank transfer verification
6. Privacy policy, terms, support contact, app icons, store listing and testing
