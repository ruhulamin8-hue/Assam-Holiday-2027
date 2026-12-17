# How to release future updates

Everything is set up so an update takes about 10 minutes.

## Normal update
1. Change the app: edit www/index.html (or send it to Claude and ask for the change).
2. Raise the version: edit version.txt (1.0.0 -> 1.0.1, 1.1.0, 2.0.0 ...).
   The internal version code goes up by itself on every build, which Google Play requires.
3. Commit/upload the changed files to GitHub (branch main).
4. Actions tab > "Build signed AAB (Google Play)" > Run workflow. Download the .aab.
5. Play Console > your app > Production (or Internal testing) > Create new release > upload the .aab
   > write "What's new" > Review > Roll out.
Users get the update from Google Play. Their reminders and counters stay, because the package name
and signing key are the same.

## Automatic upload (optional)
After your first release is live, you can skip step 5:
1. Google Cloud: create a service account and a JSON key. Play Console > Users and permissions >
   Invite the service account email with "Release apps to testing tracks" (and production if needed).
2. Add the whole JSON text as the GitHub secret PLAY_SERVICE_ACCOUNT_JSON.
3. Run the workflow with "Upload to Google Play" ticked and pick a track.
Start with internal, check it, then promote in Play Console.

## Direct APK (no Play Store)
Actions tab > "Build APK (install directly)".
- debug: needs no secrets. Good for quick testing on your own phone.
- release: signed with your key. Tick "create_release" to get a download link under Releases.
Install: open the .apk on the phone and allow "install unknown apps".
Note: an APK signed with a different key cannot install over the Play Store version. Uninstall first.

## Yearly holiday update (for 2028)
The holiday list is the RAW block near the top of the script in www/index.html (lines like 01-15|H|Magh Bihu).
When the new Government of Assam notification is out, send the PDF to Claude and ask to
"update the app to 2028". The year numbers inside the calendar code also need changing, so do not
only edit the list.

## Never lose these
- upload-keystore.jks and its passwords (back up in two places)
- package name com.emsdigitallab.assamholidays2027
