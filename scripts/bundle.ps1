# bundle.ps1 — packages Stickman Flipbook Animator for distribution
# Usage: .\scripts\bundle.ps1 [-Mode zip|apk|all]

param(
    [ValidateSet("zip", "apk", "all")]
    [string]$Mode = "all"
)

$ErrorActionPreference = "Stop"

$pubspec = Get-Content "pubspec.yaml" -Raw
if ($pubspec -match 'version:\s*([\d.]+)') { $version = $Matches[1] } else { $version = "0.0.0" }
$stamp = Get-Date -Format "yyyyMMdd"
$appName = "stickman-flipbook-animator"

function Bundle-Zip {
    Write-Host "Packaging source zip..."
    $items = @("lib", "android", "ios", "assets", "pubspec.yaml", "README.md", "LICENSE", "NOTICE", "CONTRIBUTING.md")
    $zipName = "$appName-v$version-$stamp-src.zip"
    if (Test-Path $zipName) { Remove-Item $zipName }
    Compress-Archive -Path $items -DestinationPath $zipName -Force
    Write-Host "Created $zipName"
}

function Bundle-Apk {
    Write-Host "Building release APK..."
    flutter clean
    flutter pub get
    flutter build apk --release
    $src = "build\app\outputs\flutter-apk\app-release.apk"
    $dst = "$appName-v$version-$stamp.apk"
    Copy-Item $src $dst
    Write-Host "Created $dst"
}

switch ($Mode) {
    "zip" { Bundle-Zip }
    "apk" { Bundle-Apk }
    "all" { Bundle-Zip; Bundle-Apk }
}
