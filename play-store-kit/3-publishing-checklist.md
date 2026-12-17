# Publishing checklist

[ ] 1. Google Play developer account (one-time US$25 fee). Complete identity verification.
[ ] 2. Run create-keystore.sh (Mac/Linux/Git Bash) or create-keystore.bat (Windows).
       It makes upload-keystore.jks and prints the base64 text. Back up the .jks and passwords.
[ ] 3. Create a private GitHub repository. Upload everything in this folder (branch: main).
       Do NOT upload upload-keystore.jks.
[ ] 4. Repository > Settings > Secrets and variables > Actions. Add:
       KEYSTORE_BASE64, KEY_ALIAS (upload), KEYSTORE_PASSWORD, KEY_PASSWORD
[ ] 5. Privacy policy link: make the repository public (or use a second public repo containing only docs/),
       then Settings > Pages > Deploy from branch > main > /docs.
       The link will be https://YOUR-USERNAME.github.io/YOUR-REPO/privacy-policy.html
[ ] 6. Actions tab > Build signed AAB > Run workflow. Download the artifact (.aab).
       If a step fails, open it and copy the red error text to me.
[ ] 7. Play Console > Create app. Name: Assam Holidays 2027. App, Free. Accept the declarations.
[ ] 8. Fill App content using 2-declarations-and-answers.md.
[ ] 9. Main store listing using 1-store-listing.md and the graphics.
[ ] 10. Testing > Internal testing > Create release > upload the .aab > add yourself as a tester > install and test:
        swipe, reminder alarm (set one for 2 minutes ahead), counter, shake, dark mode.
[ ] 11. New personal developer accounts must run a closed test with at least 12 testers for 14 days
        before applying for production. Check Play Console for the current rule.
[ ] 12. Production > Create release > upload the same .aab > Review > Start rollout.

Notes
- Package name com.emsdigitallab.assamholidays2027 cannot be changed after upload.
- Keep the upload key forever. If lost, you need Google's key reset.
- For each update, run the workflow again. The version code goes up automatically.
