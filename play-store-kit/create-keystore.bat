@echo off
keytool -genkeypair -v -keystore upload-keystore.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000
echo.
echo Copy the text written to keystore-base64.txt into the GitHub secret KEYSTORE_BASE64
certutil -encodehex -f upload-keystore.jks keystore-base64.tmp 0x40000001 >nul
type keystore-base64.tmp > keystore-base64.txt
del keystore-base64.tmp
echo KEY_ALIAS secret is: upload
pause
