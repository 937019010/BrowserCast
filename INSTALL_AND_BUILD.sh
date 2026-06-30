#!/bin/bash
# BrowserCast 一键编译脚本
# 在 Termux 中运行: bash INSTALL_AND_BUILD.sh

set -e

echo "======================================"
echo "  BrowserCast 一键编译脚本"
echo "======================================"

# 1. 检查 Termux 是否安装
if ! command -v pkg &> /dev/null; then
    echo "❌ Termux 未安装！"
    echo "请从 F-Droid 安装 Termux: https://f-droid.org/packages/com.termux/"
    exit 1
fi

echo "✅ Termux 已安装"

# 2. 更新包管理器
pkg update && pkg upgrade -y

# 3. 安装编译工具
pkg install -y clang cmake python zip wget unzip openjdk-17

echo "✅ 编译工具安装完成"

# 4. 下载 Gradle
echo "📥 下载 Gradle..."
cd ~
if [ ! -f gradle-7.4.2-bin.zip ]; then
    wget -q https://raw.githubusercontent.com/gradle/gradle/v7.4.2/distribution/gradle-7.4.2-bin.zip -O gradle-7.4.2-bin.zip 2>/dev/null || \
        echo "⚠️  Gradle 下载失败，请手动下载: https://gradle.org/releases/"
fi

# 5. 解压 Gradle
if [ -f gradle-7.4.2-bin.zip ]; then
    unzip -q gradle-7.4.2-bin.zip
    export PATH=$HOME/gradle-7.4.2/bin:$PATH
    echo "✅ Gradle 已就绪"
else
    echo "❌ Gradle 未找到"
    exit 1
fi

# 6. 设置 Android SDK
export ANDROID_HOME=${ANDROID_HOME:-$HOME/Android/Sdk}
if [ ! -d "$ANDROID_HOME" ]; then
    echo "⚠️  Android SDK 未安装"
    echo "请安装 Android Studio 或手动安装 SDK"
    exit 1
fi

# 7. 进入项目目录
cd /sdcard/Download/Operit/cleanOnExit/BrowserCast

# 8. 编译 APK
echo "🔨 开始编译 APK..."
gradle assembleDebug --no-daemon

# 9. 查找 APK
echo ""
echo "======================================"
echo "  编译完成！"
echo "======================================"
find . -name "*.apk" -type f -exec ls -lh {} \;

echo ""
echo "APK 位置: app/build/outputs/apk/debug/app-debug.apk"
echo "请安装此 APK 到手机使用"

