#!/bin/bash
set -e
echo "[1/5] 更新包管理器..."
pkg update -y
pkg upgrade -y

echo "[2/5] 安装编译工具..."
pkg install -y openjdk-17 wget unzip

echo "[3/5] 下载 Gradle 8.2..."
cd ~
if [ ! -f gradle-8.2-bin.zip ]; then
    wget -q --timeout=60 --tries=3 "https://services.gradle.org/distributions/gradle-8.2-bin.zip" -O gradle-8.2-bin.zip
fi
if [ ! -d ~/gradle-8.2 ]; then
    unzip -q -o gradle-8.2-bin.zip
fi
export PATH=~/gradle-8.2/bin:$PATH
export JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-17

echo "[4/5] 配置 Android SDK 路径..."
export ANDROID_HOME=$HOME/.android-sdk
echo "ANDROID_HOME=$ANDROID_HOME"

# 如果 SDK 不存在，提示用户先安装
echo "[5/5] 开始编译..."
cd /sdcard/Download/Operit/cleanOnExit/BrowserCast

# 设置 Gradle wrapper
if [ ! -f gradlew ]; then
    echo "找不到 gradlew，正在初始化..."
    gradle wrapper --gradle-version 8.2
fi

chmod +x gradlew
./gradlew assembleDebug --no-daemon 2>&1 | tee /sdcard/Download/Operit/cleanOnExit/BrowserCast/termux_build.log

echo "=== 编译完成 ==="
echo "日志保存在: /sdcard/Download/Operit/cleanOnExit/BrowserCast/termux_build.log"
