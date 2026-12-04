$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  url           = 'https://github.com/vslavik/diff-pdf/releases/download/v0.6.0/diff-pdf-win-0.6.0.zip'
  checksum      = '2c81a2c4d68775c794429a348374ef3db2d8503540bc564169f45c3bd3ef6de5'
  checksumType  = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
