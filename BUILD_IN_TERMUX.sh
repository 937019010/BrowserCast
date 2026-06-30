#!/bin/bash
# 在 Termux 中运行此脚本编译 BrowserCast APK
# 首先需要安装 Termux 和 pkg

echo "===== BrowserCast Termux 编译脚本 ====="

# 1. 安装必要工具
pkg update && pkg upgrade -y
pkg install -y clang cmake python zip wget

# 2. 下载 Gradle
cd ~
wget -q https://raw.githubusercontent.com/gradle/gradle/v7.4.2/distribution/gradle-7.4.2-bin.zip -O gradle.zip 2>/dev/null || \
    echo "Gradle download failed, please download manually from https://gradle.org/releases/"

# 3. 解压 Gradle
if [ -f gradle.zip ]; then
    unzip -q gradle.zip
    export PATH=$HOME/gradle-7.4.2/bin:$PATH
fi

# 4. 设置 Android SDK
echo "请将 Android SDK 路径设置为 ANDROID_HOME"
export ANDROID_HOME=${ANDROID_HOME:-$HOME/Android/Sdk}

# 5. 编译项目
cd /sdcard/Download/Operit/cleanOnExit/BrowserCast
gradle assembleDebug

# 6. 查找 APK
find . -name "*.apk" -type f
echo "编译完成！APK 将在 app/build/outputs/apk/debug/ 目录中"
