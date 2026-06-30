# BrowserCast - 浏览器实时投屏应用

## 项目说明

这是一个基于 Android 的实时屏幕投屏应用，可以将手机屏幕画面推送到浏览器中观看。

## 功能特点

- ✅ 实时屏幕捕获和推流
- ✅ WebSocket 协议传输
- ✅ 浏览器直接观看，无需安装任何软件
- ✅ 支持调整帧率和画质
- ✅ 自动重连机制
- ✅ FPS 实时显示

## 使用方法

### 手机端（发射器）
1. 安装 BrowserCast APK
2. 打开应用，点击"开始投屏"
3. 允许屏幕录制权限
4. 记录显示的 WebSocket 地址（如：ws://192.168.1.100:9000）

### 浏览器端（接收器）
1. 确保浏览器和手机在同一 Wi-Fi 网络
2. 打开手机浏览器（Chrome/Safari/Edge）
3. 访问：`http://[手机IP]:9000/cast.html`
   - 例如：`http://192.168.1.100:9000/cast.html`
4. 即可实时看到手机屏幕画面

## 项目结构

```
BrowserCast/
├── app/
│   ├── src/main/
│   │   ├── java/com/browser/screencast/
│   │   │   ├── MainActivity.kt          # 主界面
│   │   │   └── ScreenCastService.kt     # 投屏服务
│   │   ├── res/
│   │   │   └── layout/
│   │   │       └── activity_main.xml    # UI 布局
│   │   └── AndroidManifest.xml          # 权限配置
│   └── build.gradle.kts                 # 依赖配置
├── cast.html                            # 浏览器端页面
├── settings.gradle.kts
├── build.gradle.kts
└── gradle.properties
```

## 技术实现

### Android 端
- **屏幕捕获**: 使用 MediaProjection API
- **图像编码**: Bitmap.compress (JPEG)
- **网络传输**: 自建 WebSocket 服务器
- **前台服务**: 保证后台持续运行

### 浏览器端
- **WebSocket 客户端**: 建立实时连接
- **Canvas 渲染**: 显示接收到的 JPEG 图像
- **自动重连**: 断线自动恢复连接
- **响应式设计**: 适配各种屏幕尺寸

## 注意事项

1. **网络要求**: 手机和浏览器必须在同一局域网
2. **防火墙**: 确保端口 9000 未被防火墙阻止
3. **性能**: 建议帧率设置为 15-20 FPS，平衡流畅度和性能
4. **权限**: 需要屏幕录制权限和网络权限

## 编译和安装

### 使用 Android Studio
1. 打开 Android Studio
2. 选择 File -> Open
3. 导航到 BrowserCast 目录
4. 等待 Gradle 同步完成
5. 连接设备或启动模拟器
6. 点击 Run 按钮

### 使用命令行
```bash
cd BrowserCast
./gradlew assembleDebug
```

APK 位置: `app/build/outputs/apk/debug/app-debug.apk`

## 自定义配置

### 修改端口
在 `ScreenCastService.kt` 中修改默认端口：
```kotlin
val port = intent.getIntExtra("port", 9000) // 修改 9000 为你想要的端口
```

### 修改画质
在 `MainActivity.kt` 中调整默认值：
```kotlin
private var fps = 15      // 帧率
private var quality = 70  // 画质 (50-90)
```

## 已知问题

1. 首次使用需要授予屏幕录制权限
2. 部分低端设备可能出现卡顿
3. 横竖屏切换可能需要重新连接

## 许可证

MIT License

## 更新日志

### v1.0.0 (2026-06-29)
- ✨ 初始版本发布
- ✅ 基本屏幕投屏功能
- ✅ 浏览器接收端
- ✅ 帧率和画质调节