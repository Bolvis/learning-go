Add-Type -AssemblyName System.Windows.Forms
$appName = 'Learning Go'
$answer = [System.Windows.Forms.MessageBox]::Show("Remove $appName from this computer?", $appName, 'YesNo', 'Question')
if ($answer -ne 'Yes') { exit 0 }

Get-Process learning_go -ErrorAction SilentlyContinue | Stop-Process -Force
Remove-Item (Join-Path ([Environment]::GetFolderPath('Programs')) "$appName.lnk") -ErrorAction SilentlyContinue
Remove-Item (Join-Path ([Environment]::GetFolderPath('Desktop')) "$appName.lnk") -ErrorAction SilentlyContinue
Remove-Item 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\LearningGo' -Recurse -ErrorAction SilentlyContinue

# The script lives inside the folder it deletes, so remove it after we exit.
$target = Join-Path $env:LOCALAPPDATA 'Programs\LearningGo'
Start-Process cmd.exe -ArgumentList "/c timeout /t 2 >nul & rmdir /s /q `"$target`"" -WindowStyle Hidden
[System.Windows.Forms.MessageBox]::Show("$appName was removed.", $appName) | Out-Null
