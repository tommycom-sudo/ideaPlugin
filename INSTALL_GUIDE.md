# 🚀 励志程序员插件 - 安装指南

## 方法一：完整构建（推荐）

### 1. 安装必要工具
- 确保安装了 **Java 17+**（已安装 ✅）
- 下载并安装 [Gradle](https://gradle.org/install/) 8.4(不要用9.1)或使用IDE内置的Gradle

### 2. 构建插件
在项目根目录执行：
```bash
# Windows
gradlew.bat buildPlugin

# Linux/Mac
./gradlew buildPlugin
```

### 3. 找到生成的插件文件
构建完成后，插件JAR文件位于：
```
build/distributions/励志程序员-1.0-SNAPSHOT.zip
```

## 方法二：手动创建JAR包

如果无法使用Gradle，可以手动创建：

### 1. 创建目录结构
```
plugin-jar/
├── META-INF/
│   └── plugin.xml
└── com/
    └── example/
        └── motivationalprogrammer/
            └── ShowQuoteAction.class
```

### 2. 编译Kotlin代码
```bash
# 需要安装Kotlin编译器
kotlinc src/main/kotlin/com/example/motivationalprogrammer/ShowQuoteAction.kt -cp "IDEA安装目录/lib/*" -d plugin-jar/
```

### 3. 创建JAR包
```bash
cd plugin-jar
jar cfv ../motivational-programmer.jar .
```

## 🔧 在IDEA中安装插件

### 离线安装步骤：

1. **打开IDEA设置**
   - Windows: `File` → `Settings` → `Plugins`
   - Mac: `IntelliJ IDEA` → `Preferences` → `Plugins`

2. **选择从磁盘安装**
   - 点击设置图标 ⚙️ → `Install Plugin from Disk...`

3. **选择插件文件**
   - 选择构建好的 `.jar` 或 `.zip` 文件
   - 例如：`motivational-programmer.jar`

4. **重启IDEA**
   - 安装完成后重启IDE生效

5. **使用插件**
   - 快捷键：`Ctrl+Alt+Q`
   - 菜单：`Tools` → `显示励志名言`

## 🎯 快速测试方案

如果想立即测试，可以：

1. **使用runIde命令**（推荐）
```bash
gradlew.bat runIde
```
这会启动一个包含插件的临时IDEA实例

2. **直接复制源码**
也可以直接在现有项目中创建Action类测试功能

## 🐛 常见问题

**Q: 构建失败怎么办？**
A: 检查Java版本（需要17+），确保网络连接正常（下载依赖）

**Q: 插件安装后找不到菜单？**
A: 检查plugin.xml中的action配置，确保group-id正确

**Q: 插件无法加载？**
A: 查看IDEA的Event Log，通常会显示具体错误信息

## 📝 注意事项

- 插件兼容IDEA 2023.2+版本
- 首次构建可能需要下载依赖，请保持网络连接
- 如遇问题可查看 `build/` 目录下的日志文件
- 下载https://github.com/gradle/gradle/raw/v8.4.0/gradle/wrapper/gradle-wrapper.jar 放到.\gradle\warpper
- 下载https://services.gradle.org/distributions/gradle-8.4-bin.zip 放在C:\Users\tq\.gradle\wrapper\dists\gradle-8.4-bin\1w5dpkrfk8irigvoxmyhowfim
- 两个文件的协作：
  gradle-wrapper.jar: 执行器，负责下载和启动指定版本的Gradle
  gradle-wrapper.properties: 配置文件，告诉执行器下载哪个版本
---

Happy Coding! 🎉