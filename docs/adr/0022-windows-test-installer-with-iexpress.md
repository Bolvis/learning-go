# ADR-0022: Build a Windows test installer with IExpress

- **Status:** Proposed
- **Date:** 2026-12-12
- **Deciders:** Dawid Stasiak

## Context

We want people outside the project to try the app on Windows and give
feedback. `flutter build windows` gives a folder (`learning_go.exe`,
`flutter_windows.dll`, plugin DLLs, `data/`) that a non-technical tester
can't easily run: they have to unzip it somewhere, find the right `.exe`,
and may be missing the Visual C++ runtime. Nothing in the repository
builds an installer yet, and a new top-level folder needs an ADR.

This is about **test builds**. Publishing to the Microsoft Store or signing
releases is a separate, later decision.

## Decision

We will keep the Windows installer scripts in `tool/installer/windows/`,
following the Dart convention that `tool/` holds development scripts that
aren't part of the app:

- `build_installer.ps1` runs `flutter build windows --release`, adds the
  Visual C++ runtime DLLs, and packages everything with **IExpress**
  (`iexpress.exe`, part of Windows) into
  `build/installer/LearningGo-Setup-<version>.exe`. The version comes from
  `pubspec.yaml`.
- `install.ps1` runs inside the installer. It installs for the current
  user into `%LOCALAPPDATA%\Programs\LearningGo` without admin rights,
  creates desktop and Start menu shortcuts, registers an uninstall entry
  under `HKCU`, and tells the user to install Go if it is missing
  (ADR-0014).
- `uninstall.ps1` removes what `install.ps1` added.

The output lives in the git-ignored `build/` folder and isn't committed.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| IExpress + PowerShell (chosen) | Ships with Windows, nothing to install; scripts are short and reviewable | Basic UI with no setup wizard; PowerShell scripts to maintain; deprecated by Microsoft but still included |
| Inno Setup | Proper wizard and uninstaller; widely used for Flutter apps | Extra tool every contributor and CI must install; its own script language |
| `msix` package (pub.dev) | Clean install and uninstall; path to the Microsoft Store | Adds a dev dependency (ADR-0009); MSIX needs a trusted certificate, so testers would have to install a certificate first |
| Zip the release folder | No tooling at all | Testers must unzip and find the `.exe`; no shortcuts; may miss the VC++ runtime |

## Consequences

- Anyone on Windows can build a test installer with one command and no
  extra tools.
- The installer isn't signed, so Windows SmartScreen warns testers. We tell
  them how to continue (`tool/installer/windows/README.md`).
- The scripts aren't covered by `flutter test`. Whoever changes them should
  check by hand that install and uninstall still work.
- If we start public releases, or need a signed installer or auto-update,
  this decision should be superseded, most likely by MSIX or Inno Setup.
