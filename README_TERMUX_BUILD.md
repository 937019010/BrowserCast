# BrowserCast Termux 编译指南

## 前提条件

1. 从 F-Droid 安装 Termux: https://f-droid.org/packages/com.termux/
2. 确保手机有至少 2GB 可用存储空间

## 编译步骤

### 1. 安装 Termux 并授权存储

打开 Termux，运行：
```bash
termux-setup-storage
```

### 2. 拷贝项目到 Termux

```bash
cp -r /sdcard/Download/Operit/cleanOnExit/BrowserCast ~/browsercast
cd ~/browsercast
```

### 3. 运行一键编译脚本

```bash
bash INSTALL_AND_BUILD.sh
```

### 4. 等待编译完成

编译大约需要 5-15 分钟。

### 5. 安装 APK

```bash
pm install app-debug.apk
```

## 替代方案

如果 Termux 编译困难，推荐使用：
1. Android Studio（电脑编译，最简单）
2. GitHub Actions（在线编译，免费）

