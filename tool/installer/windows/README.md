# Windows installer for test users

A one-file installer so people can try the app on Windows and give feedback
([ADR-0022](../../../docs/adr/0022-windows-test-installer-with-iexpress.md)).
It is for testing, not for public release.

## Build it

On Windows, from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File tool/installer/windows/build_installer.ps1
```

This runs `flutter build windows --release` and writes
`build/installer/LearningGo-Setup-<version>.exe`, with the version taken
from `pubspec.yaml`. Options:

- `-Flutter <path>`: path to `flutter`/`flutter.bat` if it isn't on `PATH`.
- `-SkipBuild`: package the release build that already exists.

Nothing to install: it uses IExpress and PowerShell, which come with Windows.

## What the installer does

- Installs to `%LOCALAPPDATA%\Programs\LearningGo`, for the current user
  only, with no admin rights.
- Adds shortcuts to the desktop and the Start menu, then opens the app.
- Includes the Visual C++ runtime DLLs.
- Registers itself under *Settings → Apps → Installed apps*;
  `uninstall.ps1` removes the files, shortcuts and registry entry.
  Learner progress, which lives in `shared_preferences`, is kept.
- If `go` isn't on `PATH`, tells the user to install Go from go.dev/dl.

## Tell your testers

- The installer isn't signed, so Windows SmartScreen will warn. Click
  **More info → Run anyway**.
- Running code in lessons needs Go (ADR-0014).
