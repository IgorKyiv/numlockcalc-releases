$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/IgorKyiv/numlockcalc-releases/releases/download/v4.1.0/NLCalcPro-Setup-win-x64.exe'
  checksum64     = 'F11193D479EF993F671C46832E4B5001002C557FE5A147E8400373DC43B6ADD8'
  checksumType64 = 'sha256'
  softwareName   = 'NumLock Calc Pro*'
  # Inno Setup: silent, no message boxes, no restart, no "this will install" prompt
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
