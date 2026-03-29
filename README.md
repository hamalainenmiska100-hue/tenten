# TenTen MVP (Flutter + Firebase + WebRTC)

Production-ready MVP scaffold for a cross-platform social voice app.

## Why WebRTC (vs Agora)
For the MVP, **WebRTC** is chosen because:
- no vendor lock-in;
- direct control over PTT/ping session lifecycle;
- lower long-term cost at scale;
- easier to enforce app-level consent (no autoplay).

> For faster global scaling with managed QoS, Agora can replace `VoiceRepository` later.

## Run locally
1. Install Flutter stable (`flutter --version`).
2. Create Firebase project and apps (iOS/Android/Web if needed).
3. Add generated `firebase_options.dart` from `flutterfire configure`.
4. Enable providers in Firebase Auth (Apple, Google, Email).
5. Deploy Firestore rules:
   ```bash
   firebase deploy --only firestore:rules
   ```
6. Install dependencies and run:
   ```bash
   flutter pub get
   flutter run
   ```

## Firebase schema
See `docs/firebase_schema.md`.

## Notes
- Push notifications integrated via `FirebaseMessagingService` and token registration.
- Presence, friends, safety controls, and voice signaling are Firestore-driven.
- Audio never auto-plays without explicit user action.
