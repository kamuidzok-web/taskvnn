# TASKVN — PC BUILD PACK

Đây là bản Android project để build TASKVN demo trực tiếp trên Windows PC.

## Yêu cầu

- Windows 10/11
- JDK 17
- Android SDK Platform 35
- Android SDK Build Tools 35.x
- Internet lần đầu build để Gradle tải các dependency.

Bạn không bắt buộc phải cài Android Studio để build nếu đã có JDK 17 và Android SDK.
Tuy nhiên Android Studio là cách dễ nhất để cài Android SDK.

## Cách nhanh nhất

1. Giải nén ZIP.
2. Cài JDK 17.
3. Cài Android Studio và Android SDK API 35.
4. Đóng/mở lại CMD.
5. Kiểm tra biến môi trường `ANDROID_HOME`.

Ví dụ:

```bat
setx ANDROID_HOME "%LOCALAPPDATA%\Android\Sdk"
```

Sau đó mở CMD mới.

6. Double-click `build.bat`.

Script sẽ tự tải Gradle 8.7 vào thư mục `.gradle-local` và build APK.

## APK sau khi build

```text
app\build\outputs\apk\debug\app-debug.apk
```

## Mở bằng Android Studio

Mở thư mục `TASKVN-PC-BUILD` bằng Android Studio và chọn Run.

## GitHub

Project này vẫn có `.github/workflows/build-apk.yml`, vì vậy bạn có thể upload nguyên project lên GitHub và build bằng GitHub Actions.

## Lưu ý

Đây là app demo frontend. Firebase, hệ thống thanh toán thật, API backend, ký release AAB,
bảo mật production và các dịch vụ thực tế chưa được kết nối.
