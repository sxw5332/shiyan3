package pro1

import std.console.*
import std.random.*

main(): Unit {
    println("=== 骰子游戏 ===")
    println("规则：玩家和电脑轮流掷骰子，点数大者获胜")
    println("每轮获胜得1分，先获得3分者赢得比赛")
    
    var playAgain: Bool = true
    
    while (playAgain) {
        var playerScore: Int64 = 0
        var computerScore: Int64 = 0
        var roundNumber: Int64 = 1
        var gameOver: Bool = false
        
        println("")
        println("🎮 新游戏开始！")
        println("-------------------")
        
        while (!gameOver) {
            println("")
            print("第 ")
            print(roundNumber)
            println(" 轮")
            println("-------------")
            
            // 玩家掷骰子 - 改为玩家参与
            println("🎲 玩家掷骰子")
            println("按回车键掷骰子...")
            let playerInput = Console.stdIn.readln().getOrThrow()
            
            let playerDice1 = Random().nextInt64(6) + 1
            let playerDice2 = Random().nextInt64(6) + 1
            let playerTotal = playerDice1 + playerDice2
            
            print("玩家掷出：")
            print(playerDice1)
            print(" + ")
            print(playerDice2)
            print(" = ")
            println(playerTotal)
            
            // 电脑掷骰子
            println("🤖 电脑掷骰子中...")
            let computerDice1 = Random().nextInt64(6) + 1
            let computerDice2 = Random().nextInt64(6) + 1
            let computerTotal = computerDice1 + computerDice2
            
            print("电脑掷出：")
            print(computerDice1)
            print(" + ")
            print(computerDice2)
            print(" = ")
            println(computerTotal)
            
            // 判断本轮胜负
            println("")
            if (playerTotal > computerTotal) {
                println("🎉 玩家获胜！")
                playerScore = playerScore + 1
            } else if (playerTotal < computerTotal) {
                println("💻 电脑获胜！")
                computerScore = computerScore + 1
            } else {
                println("🤝 平局！双方不得分")
                // 平局时双方都不加分，保持原分数
            }
            
            // 显示当前比分
            println("")
            println("当前比分：")
            print("玩家：")
            print(playerScore)
            print("分  vs  电脑：")
            print(computerScore)
            println("分")
            
            // 检查游戏是否结束
            if (playerScore >= 3 || computerScore >= 3) {
                gameOver = true
                
                println("")
                println("=== 游戏结束 ===")
                if (playerScore > computerScore) {
                    println("🎊 恭喜玩家赢得比赛！")
                } else if (playerScore < computerScore) {
                    println("😅 电脑赢得比赛！")
                } else {
                    println("🤝 比赛平局！")
                }
                
                print("最终比分：玩家 ")
                print(playerScore)
                print(" : ")
                print(computerScore)
                println(" 电脑")
            } else {
                // 继续下一轮
                println("")
                println("按回车键继续下一轮...")
                let continueInput = Console.stdIn.readln().getOrThrow()
                roundNumber = roundNumber + 1
            }
        }
        
        // 询问是否再玩一次
        println("")
        println("是否再玩一次？")
        println("1 - 再玩一次")
        println("2 - 退出游戏")
        print("请选择：")
        
        let choice = Console.stdIn.readln().getOrThrow()
        if (choice == "2") {
            playAgain = false
            println("")
            println("谢谢游玩！再见！👋")
        }
    }
}