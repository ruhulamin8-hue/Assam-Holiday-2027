# Assam Holidays 2027 - signed AAB for Google Play
(See START-HERE.md for the complete guide.)

## 1. Create your upload key (once, keep it safe)
keytool -genkeypair -v -keystore upload-keystore.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000

Back up the .jks file and both passwords. Never commit the .jks file.

## 2. Put the project on GitHub
Create a private repository, upload everything in this folder, branch name: main.

## 3. Add four secrets
Repository > Settings > Secrets and variables > Actions > New repository secret
- KEYSTORE_BASE64  : output of  base64 -w0 upload-keystore.jks   (Mac: base64 -i upload-keystore.jks)
- KEY_ALIAS        : upload
- KEYSTORE_PASSWORD: your keystore password
- KEY_PASSWORD     : your key password

## 4. Build
Actions tab > Build signed AAB > Run workflow.
Download the artifact "assam-holidays-2027-signed-aab" (a .aab file).

## 5. Upload
Play Console > Create app > Production (or Internal testing) > Create release > upload the .aab.
Turn on Play App Signing when asked. Each build gets a higher version code automatically.

## Before you publish
- Package name com.emsdigitallab.assamholidays2027 is permanent once uploaded. Change appId in capacitor.config.json first if you want another.
- Check Play Console's current minimum target API level. The workflow uses the newest Capacitor, which targets a recent level.
- Add your own app icon with: npx @capacitor/assets generate (needs assets/icon-only.png, 1024x1024).
- Play requires a privacy policy URL and the Data safety form. The app stores data only on the device.
- Exact alarms: Play may ask you to declare why the app uses SCHEDULE_EXACT_ALARM (user-set reminders and alarms).
