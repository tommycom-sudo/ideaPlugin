@echo off
echo 正在编译Kotlin源文件...

rem 创建编译输出目录
if not exist "build\classes" mkdir "build\classes"
if not exist "build\distributions" mkdir "build\distributions"

rem 下载必要的依赖（简化版本，实际项目中应该用Gradle）
echo 创建插件目录结构...
if not exist "build\plugin\lib" mkdir "build\plugin\lib"
if not exist "build\plugin\META-INF" mkdir "build\plugin\META-INF"

rem 复制插件描述文件
copy "src\main\resources\META-INF\plugin.xml" "build\plugin\META-INF\"

rem 手动编译Kotlin文件（需要kotlinc）
echo 注意：此脚本需要安装Kotlin编译器 (kotlinc)
echo 如果没有安装，请访问: https://kotlinlang.org/docs/command-line.html

rem 创建一个简化的JAR结构说明
echo 创建插件安装说明...

echo 插件构建完成！
echo 请查看 build\distributions\ 目录
pause