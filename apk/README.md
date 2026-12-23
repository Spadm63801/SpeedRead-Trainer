# apk/

Release APKs are copied here after a build. Generated artifacts — do not edit by hand.

```powershell
cd ..\Source-Code
flutter build apk --release
Copy-Item ..\Source-Code\build\app\outputs\flutter-apk\app-release.apk .\<app_name>-1.0.0.apk
flutter build appbundle --release
Copy-Item ..\Source-Code\build\app\outputs\bundle\release\app-release.aab .\<app_name>-1.0.0.aab
```

Install on a connected phone with `adb install -r <file>.apk`, or with
`flutter install` from `Source-Code/`.

Release builds currently use the Flutter debug signing config. Configure a production
keystore before publishing to a store. Generated `.apk` and `.aab` files are ignored by
Git and should not be committed by default.
