#!/bin/bash
# Creates your Google Play upload key and prints the base64 text for GitHub.
keytool -genkeypair -v -keystore upload-keystore.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000
echo
echo "Copy everything below into the GitHub secret KEYSTORE_BASE64:"
base64 -w0 upload-keystore.jks 2>/dev/null || base64 -i upload-keystore.jks
echo
echo "KEY_ALIAS secret is: upload"
