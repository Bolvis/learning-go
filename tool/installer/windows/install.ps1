$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms

$appName = 'Learning Go'
$target = Join-Path $env:LOCALAPPDATA 'Programs\LearningGo'
$exe = Join-Path $target 'learning_go.exe'

try {
    Get-Process learning_go -ErrorAction SilentlyContinue | Stop-Process -Force
    if (Test-Path $target) { Remove-Item $target -Recurse -Force }
    New-Item -ItemType Directory -Force $target | Out-Null
    Expand-Archive -Path (Join-Path $PSScriptRoot 'app.zip') -DestinationPath $target -Force
    Copy-Item (Join-Path $PSScriptRoot 'uninstall.ps1') $target -Force

    $shell = New-Object -ComObject WScript.Shell
    $links = @(
        (Join-Path ([Environment]::GetFolderPath('Programs')) "$appName.lnk"),
        (Join-Path ([Environment]::GetFolderPath('Desktop')) "$appName.lnk")
    )
    foreach ($path in $links) {
        $link = $shell.CreateShortcut($path)
        $link.TargetPath = $exe
        $link.WorkingDirectory = $target
        $link.IconLocation = "$exe,0"
        $link.Save()
    }

    $key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\LearningGo'
    New-Item -Path $key -Force | Out-Null
    $uninstall = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$target\uninstall.ps1`""
    Set-ItemProperty $key DisplayName $appName
    Set-ItemProperty $key DisplayVersion '__VERSION__'
    Set-ItemProperty $key Publisher 'Bolvis'
    Set-ItemProperty $key DisplayIcon $exe
    Set-ItemProperty $key InstallLocation $target
    Set-ItemProperty $key UninstallString $uninstall
    Set-ItemProperty $key NoModify 1 -Type DWord
    Set-ItemProperty $key NoRepair 1 -Type DWord

    $message = "$appName is installed. You'll find it on your desktop and in the Start menu."
    if (-not (Get-Command go -ErrorAction SilentlyContinue)) {
        $message += "`n`nTo run the code in lessons you also need Go. Install it from https://go.dev/dl (the Windows .msi), then restart $appName."
    }
    [System.Windows.Forms.MessageBox]::Show($message, $appName) | Out-Null
    Start-Process $exe -WorkingDirectory $target
} catch {
    [System.Windows.Forms.MessageBox]::Show("Installation failed:`n$($_.Exception.Message)", $appName, 'OK', 'Error') | Out-Null
    exit 1
}
