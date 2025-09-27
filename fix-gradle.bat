@echo off
echo ========================================
echo 修复Gradle Wrapper问题
echo ========================================
echo.

echo 🔧 方法1: 下载Gradle Wrapper (推荐)
echo.
echo 请打开浏览器访问以下链接：
echo https://services.gradle.org/distributions/gradle-8.4-wrapper.jar
echo.
echo 下载后将文件重命名为 gradle-wrapper.jar
echo 并放置到 gradle\wrapper\ 目录中
echo.
echo ----------------------------------------
echo.
echo 🔧 方法2: 使用已安装的Gradle
echo.
echo 如果你已经安装了Gradle，可以运行：
echo gradle wrapper
echo.
echo ----------------------------------------
echo.
echo 🔧 方法3: 使用IDEA构建 (最简单)
echo.
echo 1. 用IntelliJ IDEA打开这个项目
echo 2. 等待IDEA自动导入Gradle项目
echo 3. 在IDEA的Terminal中运行: gradlew buildPlugin
echo 4. 或者直接在IDEA中右键运行Gradle任务
echo.
echo ----------------------------------------
echo.
echo 🔧 方法4: 手动编译 (无需Gradle)
echo.

set /p choice="选择方法 (1-4) 或按回车查看手动编译步骤: "

if "%choice%"=="4" goto manual
if "%choice%"=="" goto manual
goto end

:manual
echo.
echo 📝 手动编译步骤：
echo.
echo 1. 设置CLASSPATH (替换为你的IDEA安装路径):
echo    set CLASSPATH=C:\Program Files\JetBrains\IntelliJ IDEA 2023.2\lib\*
echo.
echo 2. 编译Java文件:
echo    javac -cp "%%CLASSPATH%%" build\temp\com\example\motivationalprogrammer\ShowQuoteAction.java
echo.
echo 3. 创建JAR包:
echo    cd build\temp
echo    jar cf ..\distributions\motivational-programmer.jar .
echo    cd ..\..
echo.
echo 4. 安装插件:
echo    在IDEA中: File → Settings → Plugins → Install Plugin from Disk
echo    选择: build\distributions\motivational-programmer.jar
echo.

:end
echo.
echo 💡 提示：如果你有IDEA，推荐使用方法3！
echo.
pause