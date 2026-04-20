# Sửa lỗi Emulator không có Internet

## Vấn đề hiện tại:
```
TimeoutException after 0:00:10.000000: Future not completed
```
→ Emulator không thể kết nối internet

## Giải pháp:

### Cách 1: Restart Emulator (Thử đầu tiên)
1. Đóng emulator hiện tại
2. Mở lại emulator
3. Chạy lại: `flutter run -t lib/main_test.dart`

### Cách 2: Cold Boot Emulator
1. Mở **Android Studio** → **Device Manager**
2. Click vào **⋮** (3 chấm) bên cạnh emulator
3. Chọn **Cold Boot Now**
4. Đợi emulator khởi động lại
5. Chạy lại: `flutter run -t lib/main_test.dart`

### Cách 3: Sửa DNS cho Emulator
1. Mở **Settings** trên emulator
2. Vào **Network & Internet** → **Internet** → **AndroidWifi**
3. Click vào **⚙️** (Settings icon)
4. Chọn **Advanced** → **IP settings** → **Static**
5. Điền:
   - DNS 1: `8.8.8.8`
   - DNS 2: `8.8.4.4`
6. Save và restart emulator

### Cách 4: Sử dụng ADB để set DNS
Mở terminal và chạy:
```bash
adb root
adb shell settings put global captive_portal_http_url http://www.google.com/generate_204
adb shell settings put global captive_portal_https_url https://www.google.com/generate_204
```

### Cách 5: Chạy trên Device thật (Khuyến nghị)
1. Bật **Developer Options** trên điện thoại
2. Bật **USB Debugging**
3. Cắm điện thoại vào máy tính
4. Chạy: `flutter devices` để xem device
5. Chạy: `flutter run` (sẽ tự chọn device thật)

### Cách 6: Tạo Emulator mới
1. Mở **Android Studio** → **Device Manager**
2. Click **Create Device**
3. Chọn **Pixel 6** hoặc **Pixel 7**
4. Chọn **System Image**: **API 33** (Android 13)
5. Finish và khởi động emulator mới

## Sau khi sửa xong:
```bash
flutter run -t lib/main_test.dart
```

Nhấn nút "TEST API" và xem kết quả.
