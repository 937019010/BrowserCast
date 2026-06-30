# BrowserCast 快速编译指南

## 方案 1: 使用 Android Studio（推荐）

1. 将 `BrowserCast` 文件夹拷贝到电脑
2. 打开 Android Studio
3. File → Open → 选择 BrowserCast 文件夹
4. 等待 Gradle 同步完成
5. 点击 Run 按钮（绿色三角形）
6. APK 生成在: `app/build/outputs/apk/debug/app-debug.apk`

## 方案 2: 使用命令行编译

```bash
cd BrowserCast
./gradlew assembleDebug
```

APK 位置: `app/build/outputs/apk/debug/app-debug.apk`

## 方案 3: 在线编译（无需安装）

1. 访问 https://github.com/new
2. 创建新仓库，命名为 `browsercast`
3. 将 BrowserCast 文件夹内容上传到仓库
4. 创建 `.github/workflows/build.yml`:

```yaml
name: Build APK
on: [push]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    - uses: android-actions/setup-android@v2
    - name: Build APK
      run: cd app && ../gradlew assembleDebug
    - name: Upload APK
      uses: actions/upload-artifact@v3
      with:
        name: apk
        path: app/build/outputs/apk/debug/*.apk
```

5. 推送代码到 GitHub
6. 在 Actions 标签页查看编译进度
7. 编译完成后下载 APK

## 文件清单

编译前请确保以下文件存在：
- ✅ settings.gradle.kts
- ✅ app/build.gradle.kts  
- ✅ app/src/main/AndroidManifest.xml
- ✅ app/src/main/java/com/browser/screencast/MainActivity.kt
- ✅ app/src/main/java/com/browser/screencast/ScreenCastService.kt
- ✅ app/src/main/res/layout/activity_main.xml
- ✅ app/src/main/res/values/strings.xml
- ✅ app/src/main/res/values/themes.xml
- ✅ gradle.properties
- ✅ gradle/wrapper/gradle-wrapper.properties

## 浏览器端使用

1. 手机和电脑连接同一 Wi-Fi
2. 手机上打开 BrowserCast，点击"开始投屏"
3. 记录显示的 IP 地址（如 192.168.1.100）
4. 电脑浏览器打开: `http://192.168.1.100:9000/cast.html`
5. 即可实时看到手机屏幕

