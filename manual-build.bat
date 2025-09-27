@echo off
echo ========================================
echo 手动构建励志程序员插件
echo ========================================
echo.

rem 检查Java环境
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误：未找到Java环境
    pause
    exit /b 1
)

echo ✅ Java环境检测通过
echo.

rem 查找IntelliJ IDEA安装路径
set IDEA_PATH=""
if exist "C:\Program Files\JetBrains\IntelliJ IDEA Community Edition 2023.2" (
    set IDEA_PATH=C:\Program Files\JetBrains\IntelliJ IDEA Community Edition 2023.2
) else if exist "C:\Program Files\JetBrains\IntelliJ IDEA 2023.2" (
    set IDEA_PATH=C:\Program Files\JetBrains\IntelliJ IDEA 2023.2
) else if exist "C:\Program Files\JetBrains\IntelliJ IDEA Community Edition 2024.1" (
    set IDEA_PATH=C:\Program Files\JetBrains\IntelliJ IDEA Community Edition 2024.1
) else if exist "C:\Program Files\JetBrains\IntelliJ IDEA 2024.1" (
    set IDEA_PATH=C:\Program Files\JetBrains\IntelliJ IDEA 2024.1
)

if %IDEA_PATH%=="" (
    echo ⚠️  警告：未自动找到IDEA安装路径
    echo 请手动设置IDEA_PATH变量
    set /p IDEA_PATH="请输入IDEA安装路径 (例如: C:\Program Files\JetBrains\IntelliJ IDEA 2023.2): "
)

echo 🔍 使用IDEA路径: %IDEA_PATH%
echo.

rem 设置classpath
set CLASSPATH=%IDEA_PATH%\lib\*

rem 编译Java文件
echo 🔨 编译Java源文件...
javac -cp "%CLASSPATH%" "build\temp\com\example\motivationalprogrammer\ShowQuoteAction.java"

if %errorlevel% neq 0 (
    echo ❌ 编译失败！
    echo 请检查IDEA路径是否正确，或者尝试在IDEA中直接构建项目
    pause
    exit /b 1
)

echo ✅ 编译成功！
echo.

rem 创建JAR包
echo 📦 创建JAR包...
cd build\temp
jar cf ..\distributions\motivational-programmer.jar .
cd ..\..

if exist "build\distributions\motivational-programmer.jar" (
    echo ✅ 插件JAR包创建成功！
    echo.
    echo 📍 插件位置: build\distributions\motivational-programmer.jar
    echo.
    echo 🚀 安装步骤：
    echo 1. 打开IntelliJ IDEA
    echo 2. File → Settings → Plugins
    echo 3. 点击齿轮图标 → Install Plugin from Disk...
    echo 4. 选择: build\distributions\motivational-programmer.jar
    echo 5. 重启IDEA
    echo 6. 使用快捷键 Ctrl+Alt+Q 测试插件
    echo.
    echo 🎉 构建完成！
) else (
    echo ❌ JAR包创建失败
)

echo.
pause