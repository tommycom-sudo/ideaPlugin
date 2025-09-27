@echo off
echo ========================================
echo 励志程序员插件 - 快速构建脚本
echo ========================================
echo.

rem 检查Java环境
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误：未找到Java环境
    echo 请安装Java 17或更高版本
    pause
    exit /b 1
)

echo ✅ Java环境检测通过

rem 创建构建目录
echo 📁 创建构建目录...
if not exist "build" mkdir build
if not exist "build\temp" mkdir build\temp
if not exist "build\temp\META-INF" mkdir build\temp\META-INF
if not exist "build\temp\com\example\motivationalprogrammer" mkdir build\temp\com\example\motivationalprogrammer
if not exist "build\distributions" mkdir build\distributions

rem 复制插件描述文件
echo 📋 复制插件配置...
copy "src\main\resources\META-INF\plugin.xml" "build\temp\META-INF\" >nul

rem 创建简化的Java版本（如果没有Kotlin编译器）
echo 🔧 创建Java版本的Action类...
(
echo package com.example.motivationalprogrammer;
echo.
echo import com.intellij.openapi.actionSystem.AnAction;
echo import com.intellij.openapi.actionSystem.AnActionEvent;
echo import com.intellij.openapi.ui.Messages;
echo import java.util.Random;
echo.
echo public class ShowQuoteAction extends AnAction {
echo.
echo     private static final String[] motivationalQuotes = {
echo         "代码如诗，程序员是诗人 🎭\nCode is poetry, programmers are poets",
echo         "今天又是调试的一天，但我们不放弃！💪\nAnother day of debugging, but we never give up!",
echo         "Bug不是错误，是通往完美的垫脚石 🐛→✨\nBugs are not mistakes, they are stepping stones to perfection",
echo         "咖啡 + 代码 = 魔法 ☕️💻✨\nCoffee + Code = Magic",
echo         "每一行代码都是改变世界的可能 🌍\nEvery line of code is a possibility to change the world"
echo     };
echo.
echo     @Override
echo     public void actionPerformed^(AnActionEvent e^) {
echo         String randomQuote = motivationalQuotes[new Random^(^).nextInt^(motivationalQuotes.length^)];
echo         Messages.showInfoMessage^(e.getProject^(^), randomQuote, "💻 励志程序员 💻"^);
echo     }
echo }
) > "build\temp\com\example\motivationalprogrammer\ShowQuoteAction.java"

echo 📦 创建JAR包结构说明文件...
(
echo 插件文件结构：
echo.
echo motivational-programmer.jar
echo ├── META-INF/
echo │   └── plugin.xml
echo └── com/
echo     └── example/
echo         └── motivationalprogrammer/
echo             └── ShowQuoteAction.class
echo.
echo 要完成构建，需要：
echo 1. 编译Java文件为.class文件
echo 2. 打包成JAR文件
echo.
echo 如果你有IntelliJ IDEA：
echo 1. 打开这个项目
echo 2. 右键点击 ShowQuoteAction.java
echo 3. 选择 "Compile"
echo 4. 然后手动创建JAR包
echo.
echo 或者使用命令行：
echo javac -cp "IDEA安装路径/lib/*" build/temp/com/example/motivationalprogrammer/ShowQuoteAction.java
echo jar cf build/distributions/motivational-programmer.jar -C build/temp .
) > "build\BUILD_INSTRUCTIONS.txt"

echo.
echo ✅ 准备工作完成！
echo.
echo 📖 接下来的步骤：
echo 1. 查看 build/BUILD_INSTRUCTIONS.txt 了解详细构建步骤
echo 2. 或者直接使用 gradlew.bat runIde 运行测试
echo 3. 安装说明请查看 INSTALL_GUIDE.md
echo.
echo 🎯 快速测试：如果你有IDEA，可以直接打开此项目并运行！
echo.
pause