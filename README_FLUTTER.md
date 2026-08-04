# 📱 DukaBot AI - Mwongozo wa Kuendesha kwenye Android Studio na Kujenga Android App Bundle (.aab)

Habari! Mradi huu umezalishwa kikamilifu kwa kutumia muundo rasmi wa **Flutter 3.x** uliotengenezwa mahususi kwa ajili ya simu za Android (Android Studio) na kuunganishwa na Mfumo wa Mauzo na Stoki wa Tanzania.

---

## 🚀 Hatua za Kuufungua Mradi Kwenye Android Studio (Step-by-Step Guide)

### 1. Pakua / Copy Mafile ya Flutter
Mafile yote ya Flutter yapo kwenye folda la `/flutter_app` katika mradi huu:
* `pubspec.yaml`
* `lib/main.dart`
* `lib/providers/store_provider.dart`
* `lib/models/product.dart`
* `lib/models/sale.dart`
* `lib/screens/dashboard_screen.dart`
* `lib/screens/pos_screen.dart`
* `lib/screens/products_screen.dart`
* `lib/screens/ai_assistant_screen.dart`
* `android/app/build.gradle`
* `android/app/src/main/AndroidManifest.xml`

---

### 2. Fungua Kwenye Android Studio
1. Fungua **Android Studio**.
2. Chagua **Open an Existing Project**.
3. Elekeza kwenye folda la `flutter_app`.
4. Baada ya mradi kufunguka, fungua **Terminal** ndani ya Android Studio na uendeshe amri hii kupakua maktaba zote:
   ```bash
   flutter pub get
   ```

---

### 3. Kuendesha Kwenye Emulator au Simu ya Mkononi
1. Chomeka simu yako ya Android kupitia USB (Washa *USB Debugging*) au washa Android Emulator.
2. Bonyeza kitufe cha kijani cha **Play (Run)** au endesha kwenye Terminal:
   ```bash
   flutter run
   ```

---

## 📦 Jinsi ya Kujenga File la `.aab` (Android App Bundle) kwa Ajili ya Google Play Store

Ili kupakia application yako kwenye Google Play Console, unahitaji file la **Android App Bundle (.aab)**:

1. Fungua Terminal ya Android Studio ndani ya mradi na uendeshe amri hii:
   ```bash
   flutter build appbundle --release
   ```

2. File lako la `.aab` litazalishwa kwenye anwani hii:
   `build/app/outputs/bundle/release/app-release.aab`

3. Unaweza kuchukua file hilo la `app-release.aab` moja kwa moja na kuliupload kwenye Google Play Console -> Production / Internal Testing!

---

### 🔥 Sifa Kuu Zilizomo Kwenye Flutter App Hii:
- **POS & Risiti:** Mfumo wa kukata risiti na kuchagua njia za malipo za Tanzania (M-Pesa, Tigo-Pesa, Airtel Money, Cash).
- **Maji & Bidhaa za Tanzania:** Picha halisi za maji (Kilimanjaro, Uhai, GSM), Unga wa Sembe Azam, Mchele wa Kyela Mbeya n.k.
- **Upload Image & Camera:** Uwezo wa kupiga picha ya bidhaa stoni kwa kutumia kamera ya simu.
- **Mshauri wa Biashara wa Sauti (AI Assistant):** Mfumo wa ushauri kwa Kiswahili.
