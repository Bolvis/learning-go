# Builds a Windows installer for test users (ADR-0022).
#
#   powershell -ExecutionPolicy Bypass -File tool/installer/windows/build_installer.ps1
#
# Output: build/installer/LearningGo-Setup-<version>.exe
param(
    # Path to flutter, if it is not on PATH.
    [string]$Flutter = 'flutter',
    # Package the existing release build instead of building again.
    [switch]$SkipBuild
)
$ErrorActionPreference = 'Stop'

$here = $PSScriptRoot
$project = (Resolve-Path (Join-Path $here '..\..\..')).Path
$bundle = Join-Path $project 'build\windows\x64\runner\Release'
$out = Join-Path $project 'build\installer'
$work = Join-Path $out 'work'

$versionLine = Select-String -Path (Join-Path $project 'pubspec.yaml') -Pattern '^version:\s*([^+\s]+)'
$version = $versionLine.Matches[0].Groups[1].Value

if (-not $SkipBuild) {
    Push-Location $project
    try {
        & $Flutter build windows --release
        if ($LASTEXITCODE -ne 0) { throw 'flutter build windows failed.' }
    } finally {
        Pop-Location
    }
}
if (-not (Test-Path (Join-Path $bundle 'learning_go.exe'))) {
    throw "No release build in $bundle. Run without -SkipBuild."
}

Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
$app = Join-Path $work 'app'
$stage = Join-Path $work 'stage'
New-Item -ItemType Directory -Force $stage | Out-Null

# App files plus the Visual C++ runtime, so it works on PCs without it.
Copy-Item $bundle $app -Recurse
foreach ($dll in 'msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll') {
    Copy-Item (Join-Path $env:WINDIR "System32\$dll") $app
}
Compress-Archive -Path "$app\*" -DestinationPath (Join-Path $stage 'app.zip') -Force

(Get-Content (Join-Path $here 'install.ps1') -Raw).Replace('__VERSION__', $version) |
    Set-Content (Join-Path $stage 'install.ps1') -Encoding UTF8
Copy-Item (Join-Path $here 'uninstall.ps1') $stage

# IExpress ships with Windows and turns the files into one self-extracting
# .exe that runs install.ps1.
$target = Join-Path $out "LearningGo-Setup-$version.exe"
$sed = @"
[Version]
Class=IEXPRESS
SEDVersion=3
[Options]
PackagePurpose=InstallApp
ShowInstallProgramWindow=0
HideExtractAnimation=0
UseLongFileName=1
InsideCompressed=0
CAB_FixedSize=0
CAB_ResvCodeSigning=0
RebootMode=N
InstallPrompt=%InstallPrompt%
DisplayLicense=%DisplayLicense%
FinishMessage=%FinishMessage%
TargetName=%TargetName%
FriendlyName=%FriendlyName%
AppLaunched=%AppLaunched%
PostInstallCmd=%PostInstallCmd%
AdminQuietInstCmd=%AdminQuietInstCmd%
UserQuietInstCmd=%UserQuietInstCmd%
SourceFiles=SourceFiles
[Strings]
InstallPrompt=Install Learning Go?
DisplayLicense=
FinishMessage=
TargetName=$target
FriendlyName=Learning Go Setup
AppLaunched=powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File install.ps1
PostInstallCmd=<None>
AdminQuietInstCmd=
UserQuietInstCmd=
FILE0="app.zip"
FILE1="install.ps1"
FILE2="uninstall.ps1"
[SourceFiles]
SourceFiles0=$stage\
[SourceFiles0]
%FILE0%=
%FILE1%=
%FILE2%=
"@
$sedPath = Join-Path $work 'learning_go.sed'
Set-Content $sedPath $sed -Encoding ASCII
Remove-Item $target -ErrorAction SilentlyContinue
Start-Process "$env:WINDIR\System32\iexpress.exe" -ArgumentList '/N', '/Q', $sedPath -Wait
if (-not (Test-Path $target)) { throw 'IExpress did not produce the installer.' }
Write-Host "Installer: $target"
