# AL-DURRA ELECTRONICS - Demo Applications

## Customer & Driver Demo Apps (Flutter)

Two local demo applications for AL-DURRA ELECTRONICS — fully mock, no backend, no payments, no real maps.

### Apps

| App | Description | APK |
|-----|-------------|-----|
| **Customer App** (`al_durra_demo`) | Browse products, manage cart, checkout in Arabic/English. Light/dark mode. Hidden demo controls (tap version 5 times). 31 products × 6 categories. EGP currency format `EGP 89,999`. Hotline `19555`. 3 branches: Cairo, Giza, Alexandria. | [Download APK](https://github.com/your-username/al-durra_demo/releases) |
| **Driver Delivery App** (`delivery_app`) | Mock delivery assignments, pickup & dropoff, earnings tracking, OTP verification. Arabic RTL support. Accept/confirm/reject orders. Dashboard with earnings summary. | [Download APK](https://github.com/your-username/delivery_app/releases) |

### Landing Page

Visit the landing page for app details and download links:
`landing_page_download.html` (served from GitHub Pages or raw URL)

### Features (both apps)

- ✅ Bilingual EN/AR with automatic RTL
- ✅ Light & dark theme support
- ✅ Hidden demo panel (tap version label 5 times)
- ✅ EGP currency: `EGP 89,999` format
- ✅ 31 mock products across 6 categories
- ✅ 3 branches: Cairo, Giza, Alexandria
- ✅ Hotline: `19555`
- ✅ Fully local — no internet/backend required
- ✅ End-to-end flow tests (6 customer + 4 driver tests)

### Development

- `flutter analyze` — No issues found
- `flutter test` — All 10 tests passing (6 customer + 4 driver)
- `flutter build web --release` — Both apps build to web
- `flutter build apk --release` — Both apps build to Android APK

### Testing

**Customer tests** (6):
1. Add to cart → checkout → confirm order
2. Switching to Arabic rebuilds in RTL
3. Cart badge persists across tabs
4. Five taps on version label opens demo panel
5. Arabic flow usable end-to-end
6. (Additional flow tests)

**Driver tests** (4):
1. Accept order → pickup → complete delivery
2. Wrong OTP keeps delivery open (error shown)
3. Arabic language switch with RTL
4. Driver app Arabic switches and stays usable

### APK Downloads

Release APKs are published on GitHub Releases. See the respective repositories below.

---

**Note:** These are demo applications with mock data only. No backend, payments, maps, or real APIs are connected.