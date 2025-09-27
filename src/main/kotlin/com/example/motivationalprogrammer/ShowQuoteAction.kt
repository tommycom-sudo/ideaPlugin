package com.example.motivationalprogrammer

import com.intellij.openapi.actionSystem.AnAction
import com.intellij.openapi.actionSystem.AnActionEvent
import com.intellij.openapi.ui.Messages
import kotlin.random.Random

class ShowQuoteAction : AnAction() {

    private val motivationalQuotes = listOf(
        "代码如诗，程序员是诗人 🎭\nCode is poetry, programmers are poets",
        "今天又是调试的一天，但我们不放弃！💪\nAnother day of debugging, but we never give up!",
        "Bug不是错误，是通往完美的垫脚石 🐛→✨\nBugs are not mistakes, they are stepping stones to perfection",
        "咖啡 + 代码 = 魔法 ☕️💻✨\nCoffee + Code = Magic",
        "每一行代码都是改变世界的可能 🌍\nEvery line of code is a possibility to change the world",
        "编程不是工作，是艺术创作 🎨\nProgramming is not work, it's artistic creation",
        "404错误：放弃未找到 🔍\n404 Error: Giving up not found",
        "真正的程序员用键盘改变世界 ⌨️🌎\nReal programmers change the world with keyboards",
        "代码审查：让我们一起变得更强 💪👥\nCode review: Let's get stronger together",
        "重构是程序员的冥想 🧘‍♂️\nRefactoring is a programmer's meditation",
        "Stack Overflow是程序员的百科全书 📚\nStack Overflow is a programmer's encyclopedia",
        "编程三境界：能跑就行→优雅简洁→艺术品 🎯\nThree stages of programming: It works → Elegant → Art",
        "今天的bug是明天的经验 📈\nToday's bugs are tomorrow's experience",
        "代码千万条，注释第一条 📝\nA thousand lines of code, comments come first",
        "程序员的浪漫：变量命名都很用心 💝\nProgrammer's romance: naming variables with care"
    )

    override fun actionPerformed(e: AnActionEvent) {
        val randomQuote = motivationalQuotes[Random.nextInt(motivationalQuotes.size)]

        Messages.showInfoMessage(
            e.project,
            randomQuote,
            "💻 励志程序员 💻"
        )
    }
}