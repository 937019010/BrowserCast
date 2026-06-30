#!/bin/bash
set -e

echo "========================================"
echo "  BrowserCast - Termux 一键编译脚本"
echo "========================================"
echo ""

# 步骤 1: 更新包管理器
echo "[1/6] 更新包管理器..."
pkg update -y
pkg upgrade -y

# 步骤 2: 安装编译工具
echo "[2/6] 安装 OpenJDK 17 和工具..."
pkg install -y openjdk-17 wget unzip

# 步骤 3: 下载并解压 Gradle
echo "[3/6] 下载 Gradle 8.2..."
cd ~
if [ ! -f gradle-8.2-bin.zip ]; then
    wget -q --timeout=60 --tries=3 "https://services.gradle.org/distributions/gradle-8.2-bin.zip" -O gradle-8.2-bin.zip
fi
if [ ! -d ~/gradle-8.2 ]; then
    unzip -q -o gradle-8.2-bin.zip
fi
export PATH=~/gradle-8.2/bin:$PATH
export JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-17

# 步骤 4: 检查 Android SDK
echo "[4/6] 检查 Android SDK..."
export ANDROID_HOME=$HOME/.android-sdk
if [ ! -d "$ANDROID_HOME" ]; then
    echo "警告: 未找到 Android SDK，请先安装 SDK Manager"
    echo "如需安装 SDK，请运行: sdkmanager "platforms;android-34" "build-tools;35.0.0""
    exit 1
fi

# 步骤 5: 进入项目目录
echo "[5/6] 进入项目目录..."
cd /sdcard/Download/Operit/cleanOnExit/BrowserCast

# 初始化 Gradle Wrapper（如果不存在）
if [ ! -f gradlew ]; then
    echo "初始化 Gradle Wrapper..."
    gradle wrapper --gradle-version 8.2
fi

chmod +x gradlew

# 步骤 6: 编译 APK
echo "[6/6] 开始编译 APK..."
echo ""
./gradlew assembleDebug --no-daemon 2>&1 | tee /sdcard/Download/Operit/cleanOnExit/BrowserCast/termux_build.log

# 检查编译结果
if [ -f app/build/outputs/apk/debug/app-debug.apk ]; then
    echo ""
    echo "========================================"
    echo "  编译成功！"
    echo "========================================"
    echo "APK 路径: /sdcard/Download/Operit/cleanOnExit/BrowserCast/app/build/outputs/apk/debug/app-debug.apk"
    echo "文件大小: $(du -h app/build/outputs/apk/debug/app-debug.apk | cut -f1)"
    echo ""
    echo "您可以使用以下命令安装 APK:"
    echo "termux-setup-storage"
    echo "pm install /sdcard/Download/Operit/cleanOnExit/BrowserCast/app/build/outputs/apk/debug/app-debug.apk"
else
    echo ""
    echo "========================================"
    echo "  编译失败！"
    echo "========================================"
    echo "请查看日志: /sdcard/Download/Operit/cleanOnExit/BrowserCast/termux_build.log"
    exit 1
fi
