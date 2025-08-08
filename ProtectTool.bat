Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "JJSPloit & Roblox Protector"
$form.Size = New-Object System.Drawing.Size(300,200)
$form.StartPosition = "CenterScreen"

$lockBtn = New-Object System.Windows.Forms.Button
$lockBtn.Text = "Lock Folders"
$lockBtn.Size = New-Object System.Drawing.Size(120,40)
$lockBtn.Location = New-Object System.Drawing.Point(80,30)

$unlockBtn = New-Object System.Windows.Forms.Button
$unlockBtn.Text = "Unlock Folders"
$unlockBtn.Size = New-Object System.Drawing.Size(120,40)
$unlockBtn.Location = New-Object System.Drawing.Point(80,90)

$form.Controls.Add($lockBtn)
$form.Controls.Add($unlockBtn)

# Paths to lock
$paths = @(
    "$env:LOCALAPPDATA\Roblox",
    "$env:LOCALAPPDATA\Temp\Roblox",
    "$env:USERPROFILE\Downloads\JJSploit"
)

$lockBtn.Add_Click({
    foreach ($p in $paths) {
        if (Test-Path $p) {
            Start-Process cmd.exe "/c takeown /F `"$p`" /R /D Y && icacls `"$p`" /grant $env:USERNAME:F /T && icacls `"$p`" /deny *S-1-1-0:(DE,DC) /T" -Verb RunAs -WindowStyle Hidden
        }
    }
    [System.Windows.Forms.MessageBox]::Show("Folders are now LOCKED!", "Done")
})

$unlockBtn.Add_Click({
    foreach ($p in $paths) {
        if (Test-Path $p) {
            Start-Process cmd.exe "/c icacls `"$p`" /remove:d *S-1-1-0 /T" -Verb RunAs -WindowStyle Hidden
        }
    }
    [System.Windows.Forms.MessageBox]::Show("Folders are now UNLOCKED!", "Done")
})

$form.Topmost = $true
$form.Add_Shown({$form.Activate()})
[void]$form.ShowDialog()
