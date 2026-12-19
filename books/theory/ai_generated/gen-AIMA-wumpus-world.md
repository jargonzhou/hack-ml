# > terms in a wumpus world

在《人工智能：一种现代的方法》（AIMA）中，**Wumpus 世界（Wumpus World）**是一个用于展示“基于知识的智能体”如何进行逻辑推理、规划和决策的经典网格游戏环境。 [1] 
为了准确理解这个环境，需要掌握以下核心术语，这些术语在书中通常被划分为环境要素（Environment）、感知（Percepts）、动作（Actions）和性能度量（Performance Measures）（即 PEAS 描述框架）。 [2, 3, 4] 
------------------------------
## 1. 环境要素 (Environment Elements)
Wumpus 世界通常是一个 4×4 的网格迷宫，包含以下核心实体： [5, 6, 7] 

* Agent (智能体)：玩家控制的角色，从格子 [1,1] 出发，任务是寻宝并活着出来。
* Wumpus (怪兽)：一只潜伏在某个格子里的怪兽。它不会移动，但会吃掉进入它所在格子的智能体。
* Pit (深坑)：随机分布在多个格子中的陷阱。智能体一旦掉入就会死亡。通常每个格子（除了起始格）有 20% 的概率成为深坑。
* Gold (金子)：藏在某个格子里的宝藏。智能体的终极目标就是找到它。 [8, 9, 10] 

## 2. 感知术语 (Percepts)
智能体每进入一个格子，其传感器会接收到一个包含 5 个元素的元组（Tuple）。这些术语在书中有着严格的逻辑对应关系：

* Stench (臭气)：在 Wumpus 所在格子及其相邻的上下左右格子中可以感知到。代表怪兽就在附近。
* Breeze (微风)：在 Pit (深坑) 所在格子及其相邻的上下左右格子中可以感知到。代表附近有陷阱。
* Glitter (闪光)：在 Gold (金子) 所在的格子中可以感知到。代表宝藏就在脚下。
* Bump (撞击)：当智能体试图向前移动并撞到迷宫外墙时感知到。
* Scream (惨叫)：当智能体射出箭矢并成功击杀 Wumpus 时，整个迷宫的任何地方都能听见这一声惨叫。 [11, 12, 13, 14, 15] 

## 3. 动作术语 (Actions)
智能体在任意时间步可以采取以下 6 种离散动作：

* Forward (向前)：朝当前面对的方向前进一格。
* TurnLeft / TurnRight (左转/右转)：原地顺时针或逆时针旋转 90 度。
* Grab (抓取)：捡起当前格子里的金子（只有当感知到 Glitter 时才有效）。
* Shoot (射击)：朝当前面对的方向直线射出一支箭。智能体只有一支箭。箭会一直向前飞，直到射中 Wumpus（将其杀死）或撞到外墙。
* Climb (攀爬)：从起始格子 [1,1] 爬出迷宫，结束游戏。 [16, 17, 18, 19] 

## 4. 性能度量与状态 (Performance & States)
用于评估智能体表现的计分系统和环境特征术语：

* Score (得分)：
* 初始分数为 0。
   * 每采取一个动作（移动/转向/射击）：-1 分。
   * 射出箭矢（消耗唯一资产）：额外 -10 分。
   * 掉入深坑或被 Wumpus 吃掉（游戏失败）：-1000 分。
   * 带着金子成功 Climb 爬出迷宫（游戏胜利）：+1000 分。 [20] 
* Safe (安全)：通过逻辑推理（如没有微风和臭气），百分之百确定没有 Wumpus 和 Pit 的格子。
* Visited (已访问)：智能体已经走过并获取了确切感知的格子。

------------------------------
## 5. 命题逻辑表示术语 (Logical Representation Terms)
在书中编写推理代码时，通常会使用以下命题符号来描述世界：

* $P_{x,y}$：格子 $[x,y]$ 包含一个 Pit。
* $W_{x,y}$：格子 $[x,y]$ 包含 Wumpus。
* $B_{x,y}$：格子 $[x,y]$ 能够感知到 Breeze。
* $S_{x,y}$：格子 $[x,y]$ 能够感知到 Stench。
* 知识库规则示例：$B_{1,1} \iff (P_{1,2} \lor P_{2,1})$（含义：$[1,1]$ 有微风，当且仅当 $[1,2]$ 或 $[2,1]$ 有深坑）。

------------------------------
在 Wumpus 世界中，智能体正是利用这些术语构建逻辑句子，并通过前文提到的 TELL 和 ASK 机制进行归结证明。例如，通过 $S_{1,1} \land \neg S_{2,1}$ 推导出 $W_{1,2}$ 是绝对安全的。
你想看看如何用这些术语写出一段具体的命题逻辑推理公式，还是想了解它在一阶逻辑中是如何扩展的？

- [1] [https://medium.com](https://medium.com/@co.2022.oschauhan/problem-formulation-wumpus-world-9045e58c8cce)
- [2] [https://www.scribd.com](https://www.scribd.com/document/650154262/The-Wumpus-World-in-Artificial-intelligence)
- [3] [https://www.scribd.com](https://www.scribd.com/document/936238935/AI-EX-9)
- [4] [https://www.researchgate.net](https://www.researchgate.net/figure/a-A-typical-Wumpus-world-1b-Movements-necessary-for-the-plan_fig1_273011444)
- [5] [https://www.appliedaicourse.com](https://www.appliedaicourse.com/blog/wumpus-world-in-artificial-intelligence/)
- [6] [https://www.naukri.com](https://www.naukri.com/code360/library/wumpus-world-in-ai)
- [7] [https://www.scribd.com](https://www.scribd.com/presentation/885271233/Wumpus-World-Example-in-AI)
- [8] [https://www.educative.io](https://www.educative.io/answers/what-is-the-wumpus-world-in-artificial-intelligence)
- [9] [https://warwick.ac.uk](https://warwick.ac.uk/fac/sci/dcs/research/em/publications/web-em/01/wumpus.pdf)
- [10] [https://www.scribd.com](https://www.scribd.com/presentation/885271233/Wumpus-World-Example-in-AI)
- [11] [https://www.cs.rochester.edu](https://www.cs.rochester.edu/trac/quagents/wiki/Wumpus%20World)
- [12] [https://medium.com](https://medium.com/counterarts/what-is-the-wumpus-world-fd417573ac58)
- [13] [https://www.naukri.com](https://www.naukri.com/code360/library/wumpus-world-in-ai)
- [14] [https://www.linkedin.com](https://www.linkedin.com/pulse/chatgpt-understands-first-order-logic-christopher-logan-gvewe)
- [15] [https://www.cs.rochester.edu](https://www.cs.rochester.edu/trac/quagents/wiki/Wumpus%20World)
- [16] [https://www.chegg.com](https://www.chegg.com/homework-help/questions-and-answers/wumpus-world-revisited-goal-game-achieve-highest-score-non-special-move-costs-1-point-turn-q49297798)
- [17] [https://www.scaler.com](https://www.scaler.com/topics/artificial-intelligence-tutorial/wumpus-world-in-ai/)
- [18] [https://cis.temple.edu](https://cis.temple.edu/~ingargio/cis587/readings/wumpus.shtml)
- [19] [https://medium.com](https://medium.com/@co.2022.aabais/wumpus-world-problem-formulation-763cf811a72c)
- [20] [https://www.naukri.com](https://www.naukri.com/code360/library/wumpus-world-in-ai)
