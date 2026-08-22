$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    throw "Java/JDK 17 is not installed or is not in PATH."
}

$sdk = $env:ANDROID_HOME
if (-not $sdk) { $sdk = $env:ANDROID_SDK_ROOT }
if (-not $sdk) {
    throw "ANDROID_HOME or ANDROID_SDK_ROOT is not set. Install Android Studio and the Android SDK first."
}

if (-not (Test-Path "$sdk\platforms\android-35")) {
    throw "Android SDK Platform 35 is missing. Install API 35 from Android Studio SDK Manager."
}

$gradleDir = ".gradle-local\gradle-8.7"
$gradleBat = "$gradleDir\bin\gradle.bat"

if (-not (Test-Path $gradleBat)) {
    New-Item -ItemType Directory -Force ".gradle-local" | Out-Null
    $zip = ".gradle-local\gradle.zip"
    Invoke-WebRequest "https://services.gradle.org/distributions/gradle-8.7-bin.zip" -OutFile $zip
    Expand-Archive $zip -DestinationPath ".gradle-local" -Force
    Remove-Item $zip -Force
}

& $gradleBat --no-daemon :app:assembleDebug
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ""
Write-Host "BUILD SUCCESSFUL"
Write-Host "APK: $PWD\app\build\outputs\apk\debug\app-debug.apk"
