@echo off
setlocal EnableExtensions
cd /d "%~dp0"

echo ==========================================
echo          TASKVN - PC APK BUILDER
echo ==========================================
echo.

where java >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Java is not installed or not in PATH.
  echo Install JDK 17, then reopen this window.
  pause
  exit /b 1
)

java -version
echo.

if "%ANDROID_HOME%"=="" if "%ANDROID_SDK_ROOT%"=="" (
  echo [ERROR] Android SDK was not found.
  echo Install Android Studio once and make sure the Android SDK is installed.
  echo Then set ANDROID_HOME, for example:
  echo   setx ANDROID_HOME "C:\Users\YOURNAME\AppData\Local\Android\Sdk"
  pause
  exit /b 1
)

set "SDK=%ANDROID_HOME%"
if "%SDK%"=="" set "SDK=%ANDROID_SDK_ROOT%"

if not exist "%SDK%\platforms\android-35" (
  echo [ERROR] Android SDK Platform 35 is missing.
  echo In Android Studio: SDK Manager - install Android 15 / API 35.
  pause
  exit /b 1
)

if not exist ".gradle-local\gradle-8.7\bin\gradle.bat" (
  echo [INFO] Downloading Gradle 8.7...
  if not exist ".gradle-local" mkdir ".gradle-local"
  powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$u='https://services.gradle.org/distributions/gradle-8.7-bin.zip';" ^
    "$o='.gradle-local\gradle.zip';" ^
    "Invoke-WebRequest -UseBasicParsing $u -OutFile $o;" ^
    "Expand-Archive -Path $o -DestinationPath '.gradle-local' -Force;" ^
    "Remove-Item $o -Force"
  if errorlevel 1 (
    echo [ERROR] Could not download Gradle.
    pause
    exit /b 1
  )
)

echo.
echo [INFO] Building TASKVN debug APK...
call ".gradle-local\gradle-8.7\bin\gradle.bat" --no-daemon :app:assembleDebug
if errorlevel 1 (
  echo.
  echo [ERROR] Build failed. Read the error above.
  pause
  exit /b 1
)

echo.
echo ==========================================
echo BUILD SUCCESSFUL
echo ==========================================
echo APK:
echo %cd%\app\build\outputs\apk\debug\app-debug.apk
echo.
pause
