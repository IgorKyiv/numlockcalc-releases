$ErrorActionPreference = 'Stop'

# the installer is per user, so its uninstall entry is under HKCU
[array]$keys = Get-UninstallRegistryKey -SoftwareName 'NumLock Calc Pro*'

if ($keys.Count -eq 1) {
  $packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'exe'
    silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
    file           = ($keys[0].UninstallString -replace '"', '')
    validExitCodes = @(0)
  }
  Uninstall-ChocolateyPackage @packageArgs
} elseif ($keys.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means."
} else {
  Write-Warning "$($keys.Count) matches found, nothing was uninstalled. Uninstall NumLock Calc Pro from Windows Settings > Apps."
  $keys | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
