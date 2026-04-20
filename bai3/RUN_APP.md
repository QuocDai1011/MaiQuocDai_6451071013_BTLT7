# Hướng dẫn chạy app và debug

## Bước 1: Stop app hiện tại
- Nhấn nút Stop trong IDE hoặc Ctrl+C trong terminal

## Bước 2: Chạy lại app
```bash
flutter run
```

## Bước 3: Kiểm tra log
Khi bạn nhấn "Create Post", hãy xem terminal/console sẽ hiển thị:

```
=== DEBUG: Bắt đầu tạo post ===
URL: https://69e1cb2db1cb62b9f3173d84.mockapi.io/api/blt7/posts
Data gửi đi: {"name":"...","content":"...","createdAt":...}
Status Code: 201
Response Body: {...}
```

## Nếu vẫn bị kẹt:

### Kiểm tra 1: Internet permission đã được thêm chưa?
File: `android/app/src/main/AndroidManifest.xml`
Phải có dòng:
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### Kiểm tra 2: App đã được rebuild chưa?
Sau khi thêm permission, BẮT BUỘC phải:
```bash
flutter clean
flutter pub get
flutter run
```

### Kiểm tra 3: Emulator/Device có internet không?
- Mở browser trên emulator
- Thử truy cập google.com
- Nếu không có internet → Restart emulator

### Kiểm tra 4: Xem log chi tiết
```bash
flutter run -v
```

## Nếu timeout sau 30 giây:
- Có thể do mạng chậm
- Thử restart emulator
- Thử chạy trên device thật
