# > list agent classifications in Artificial Intelligence: A Modern Approach

在经典教材《人工智能：一种现代的方法》（Artificial Intelligence: A Modern Approach, AIMA）中，作者 Stuart Russell 和 Peter Norvig 将**智能体（Intelligent Agents）**的基本程序结构归纳为 5 种核心分类。这些分类基于智能体的技术复杂度和决策机制，从最简单的硬编码反应逐步递进到具备高度自适应能力的系统。 [1, 2, 3, 4] 

根据该书第二章的内容，这五大智能体分类如下： [1, 2] 

## 1. 简单反射智能体 (Simple Reflex Agents) [5, 6] 

* 核心特征：完全基于当前感知做出决策，不考虑历史感知。
* 工作机制：使用硬编码的 “条件-动作”规则（Condition-Action Rules）。如果满足条件 X，则执行动作 Y。
* 局限性：只有在环境完全可观测（Fully Observable）时才能成功运行；缺少记忆和长远规划。
* 典型示例：医疗或家居中超过特定温度就自动断电的简易恒温器。 [7, 8, 9, 10] 

## 2. 基于模型的反射智能体 (Model-Based Reflex Agents) [11] 

* 核心特征：能够应对部分可观测（Partially Observable）的环境。
* 工作机制：在内部维持一个**“内部状态”（Internal State）**，用来追踪那些当前看不到、但之前感知到的世界变化（即拥有内部世界模型）。
* 决策依据：结合“当前感知”与“内部状态”，更新对世界的认知，然后触发相应的反射规则。
* 典型示例：自动驾驶汽车通过内部状态记录后方有车盲区，即使后视镜瞬间视野受阻也能安全变道。 [7, 12, 13, 14, 15] 

## 3. 基于目标的智能体 (Goal-Based Agents) [16] 

* 核心特征：决策不仅取决于当前和过去的状态，还取决于它想达到的目标（Goals）。
* 工作机制：利用**搜索（Search）和规划（Planning）**算法，评估当前动作是否会让自己离目标更近。
* 特点：比反射智能体更具灵活性。如果目标发生改变，只需更新目标数据，而不需要重新编写所有的底层控制规则。
* 典型示例：电子地图导航系统（输入目的地后，自动计算多步路线以到达终点）。 [7, 17, 18] 

## 4. 基于效用的智能体 (Utility-Based Agents) [19, 20] 

* 核心特征：在实现目标的基础上，进一步追求**“如何做得更好”**。
* 工作机制：使用**效用函数（Utility Function）**将不同的环境状态映射为一个实数（得分），从而量化该状态的“幸福度”或“合适度”。
* 决策依据：在面对多种可以达到目标的路径时，权衡并选择**期望效用最大化（Maximize Expected Utility）**的动作（如平衡速度、安全性、成本等折中问题）。
* 典型示例：高频股票交易算法，在控制风险和获取最大化收益之间寻找平衡点。 [3, 14, 17, 21, 22] 

## 5. 学习智能体 (Learning Agents) [23] 

* 核心特征：能够在未知的环境中运行，并通过经验自动提高性能。 [7, 24] 
* 系统架构：书中明确指出，学习智能体可以将上述任何一种智能体作为其“性能元件”，并将其拆分为 4 个概念组件：
* 性能元件 (Performance Element)：负责接收感知并挑选外部动作（即上述的 1~4 类基础体）。
   * 评判元件 (Critic)：根据给定的外部性能标准，评估智能体做得怎么样，并提供反馈。
   * 学习元件 (Learning Element)：负责利用评判元件的反馈进行改进，修改性能元件以提高未来的表现。
   * 问题产生器 (Problem Generator)：负责提出新的、具有探索性的动作尝试，从而发现更好的长期策略。 [7, 12, 25, 26] 
* 典型示例：通过多次对局和胜负反馈，不断迭代优化自身棋力与策略的围棋 AI。 [15] 

------------------------------
如果你正在研究特定章节的算法实现，我们可以深入探讨其中某一类智能体的伪代码逻辑，或者讨论它们在不同**环境类型（如确定性 vs 随机性）**下的表现。你想先了解哪一部分？

- [1] [https://www.scribd.com](https://www.scribd.com/document/789785633/AI-2nd-Chapter-Summary)
- [2] [https://en.wikipedia.org](https://en.wikipedia.org/wiki/Intelligent_agent)
- [3] [https://www.xcubelabs.com](https://www.xcubelabs.com/blog/how-different-types-of-ai-agents-work-a-comprehensive-taxonomy-and-guide/)
- [4] [https://www.eicta.iitk.ac.in](https://www.eicta.iitk.ac.in/knowledge-hub/artificial-intelligence/types-of-ai-agents)
- [5] [https://onix-systems.com](https://onix-systems.com/blog/implementing-ai-agents)
- [6] [https://clickup.com](https://clickup.com/blog/knowledge-based-agents-in-ai/)
- [7] [https://www.redhat.com](https://www.redhat.com/en/blog/understanding-ai-agent-types-simple-complex)
- [8] [https://www.chatbot.com](https://www.chatbot.com/blog/types-of-ai-agents/)
- [9] [https://imascono.com](https://imascono.com/en/types-ia/)
- [10] [https://www.analyticsvidhya.com](https://www.analyticsvidhya.com/blog/2024/10/what-are-ai-agents/)
- [11] [https://gozen.io](https://gozen.io/blog/examples-of-ai-agents-in-workplace/)
- [12] [https://people.eecs.berkeley.edu](https://people.eecs.berkeley.edu/~russell/aima1e/chapter02.pdf)
- [13] [https://repo.darmajaya.ac.id](http://repo.darmajaya.ac.id/5272/1/Artificial%20Intelligence-A%20Modern%20Approach%20%283rd%20Edition%29%20%28%20PDFDrive%20%29.pdf)
- [14] [https://www.redhat.com](https://www.redhat.com/ko/blog/understanding-ai-agent-types-simple-complex)
- [15] [https://www.coursera.org](https://www.coursera.org/articles/types-of-ai)
- [16] [https://www.solulab.com](https://www.solulab.com/a-brief-guide-on-ai-agents/)
- [17] [https://www.interlakemecalux.com](https://www.interlakemecalux.com/blog/types-of-ai-agents)
- [18] [https://medium.com](https://medium.com/@williamwarley/understanding-ai-agents-how-they-work-types-and-practical-applications-bd261845f7c3)
- [19] [https://www.techtarget.com](https://www.techtarget.com/searchenterpriseai/tip/Types-of-AI-agents-and-how-to-choose-the-right-one)
- [20] [https://www.slideshare.net](https://www.slideshare.net/slideshow/4-agent-types-3-ppt-artificial-intelligent/273154476)
- [21] [https://www.open.edu](https://www.open.edu/openlearn/mod/oucontent/view.php?id=116249&section=2.4)
- [22] [https://www.digitalocean.com](https://www.digitalocean.com/community/conceptual-articles/rag-ai-agents-agentic-rag-comparative-analysis)
- [23] [https://lumenore.com](https://lumenore.com/blog/what-are-the-different-types-of-agents/)
- [24] [https://repo.darmajaya.ac.id](http://repo.darmajaya.ac.id/4836/1/Stuart%20Russell%2C%20Peter%20Norvig-Artificial%20Intelligence_%20A%20Modern%20Approach-Prentice%20Hall%20%28%20PDFDrive%20%29.pdf)
- [25] [https://brollyacademy.com](https://brollyacademy.com/learning-agents-in-artificial-intelligence/)
- [26] [https://quantiphi.com](https://quantiphi.com/blog/types-of-ai-agents/)

# > how about knowledge-based agents?

在《人工智能：一种现代的方法》（AIMA）中，基于知识的智能体（Knowledge-Based Agents）并不是与上述 5 种基础架构并列的“第 6 种”分类，而是书本转入逻辑与推理篇章（通常在第七章 Logical Agents）时引入的一种更高层次的、声明式（Declarative）的智能体设计范式。 [1, 2, 3, 4, 5] 
如果说前五种智能体重点讨论的是“控制流结构（怎么根据输入到输出）”，那么基于知识的智能体重点讨论的是**“如何显式地表示世界并进行逻辑推理”**。 [4, 6, 7] 
## 1. 核心架构：两大支柱
根据 AIMA 的定义，一个基于知识的智能体必须包含两个核心组件： [6, 8, 9, 10, 11] 

* 知识库 (Knowledge Base, KB)：一个句子的集合。这里的“句子”是一个技术术语，指代使用**知识表示语言（Knowledge Representation Language）**表达的、关于世界的某种陈述（如一阶逻辑或命题逻辑公式）。
* 推理引擎 (Inference Engine)：负责在旧句子的基础上，运用逻辑规则推导（Infer）出新句子的机制。它让智能体能够发现“未被直接告知”或“未被直接感知”的隐藏事实。 [2, 4, 6, 7, 8, 10, 12] 

## 2. 运作机制：三个核心步骤 (TELL-ASK 循环) [13, 14] 
AIMA 为基于知识的智能体提供了一个通用的程序框架，每次接收到新的感知时，它会依次执行以下操作： [4, 7, 8, 10] 

Percept (感知) ──> [ 1. TELL 告知 ] ──> 知识库 (KB)
                                           │ (推理引擎更新状态)
Action (动作)  <── [ 3. TELL 告知 ] <── [ 2. ASK 询问 ]


   1. TELL(KB, MAKE-PERCEPT-SENTENCE(percept, t))：智能体将当前的“感知”和“时间戳 t”转化为逻辑句子，告知并存入知识库。
   2. action ← ASK(KB, MAKE-ACTION-QUERY(t))：智能体向知识库询问“在当前时间 t，我应该采取什么动作？”。推理引擎会根据 KB 内的所有知识进行逻辑推理，返回最佳动作。
   3. TELL(KB, MAKE-ACTION-SENTENCE(action, t))：智能体在执行动作前，将自己“已经做出的决定”再次告知知识库，以便记录历史，然后返回该动作并执行。 [7, 10] 

## 3. 它与前五种基础智能体的关系
基于知识的智能体实际上是对前五种智能体内部“世界模型”和“决策机制”的升级。 [15, 16] 

* 与“基于模型的反射智能体”结合：它可以用一组逻辑断言来作为其“内部状态”。例如，自动驾驶汽车不仅记录“右侧有车”，还能通过推理得出“右侧有车 → 不能右转”。
* 与“基于目标的智能体”结合：在复杂的符号规划（Symbolic Planning）中，目标本身被写成一个逻辑句子（如 $At(Home) \land Rich$）。智能体通过推理引擎不断寻找能够证明该目标可达的动作序列。 [3, 7, 12, 15, 16] 

## 4. AIMA 中的经典案例：Wumpus 世界 (Wumpus World) [17] 
为了展示基于知识的智能体的威力，Russell 和 Norvig 在书中设计了一个著名的**“Wumpus 世界”**游戏环境： [3, 17, 18] 

* 智能体在一个迷宫中移动，里面藏有深坑（Pit）、怪兽（Wumpus）和金子。
* 智能体不能直接看到怪兽或深坑，但可以感知到临近格子的“微风（Breeze）”或“臭气（Stench）”。
* 知识表现：智能体通过 TELL 逐步建立地图的逻辑推演（例如：“如果第 [1, 1] 格有微风，说明 [1, 2] 或 [2, 1] 必然有坑”）。
* 逻辑推理：通过 ASK 进行排他性推理，智能体能够百分之百确定哪一个格子是安全的，即使它从未进去过。这是单纯的反射智能体绝对无法做到的。 [3, 4, 7, 10, 15, 16, 17] 

------------------------------
基于知识的智能体代表了 AI 历史上经典的**符号主义（Symbolic AI）或声明式（Declarative）**方法——你只需告诉它事实，它自己会去推理。 [2, 4, 8, 19] 
如果你感兴趣，我们可以一起看看 AIMA 书中给出的 KB-AGENT 的标准伪代码，或者深入聊聊它是如何利用**命题逻辑（Propositional Logic）或一阶逻辑（First-Order Logic）**在 Wumpus 世界里抓怪兽的。你想了解哪个方向？ [1, 3, 7, 17, 20] 

- [1] https://aima.cs.berkeley.edu
- [2] [https://aima.cs.berkeley.edu](https://aima.cs.berkeley.edu/newchap07.pdf)
- [3] [https://aima.cs.berkeley.edu](https://aima.cs.berkeley.edu/contents.html)
- [4] [https://sema4.ai](https://sema4.ai/blog/knowledge-based-agents/)
- [5] [https://www.academia.edu](https://www.academia.edu/570298/Is_it_an_Agent_or_Just_a_Program_A_Taxonomy_for_Autonomous_Agents_Intelligent_Agents_III_Agent_Theories_Architectures_and_Languages_JP_Muller_MJ_)
- [6] [https://inst.eecs.berkeley.edu](https://inst.eecs.berkeley.edu/~cs188/textbook/logic/knowledge.html)
- [7] [https://github.com](https://github.com/Chaoses-Ib/ArtificialIntelligence/blob/main/Symbolic/Knowledge-based%20Agents.md)
- [8] [https://courses.cs.umbc.edu](https://courses.cs.umbc.edu/671/fall12/notes/09/09.ppt.pdf)
- [9] [https://www.scribd.com](https://www.scribd.com/document/850287109/Knowledge-based-agent)
- [10] [https://uomosul.edu.iq](https://uomosul.edu.iq/en/computerscience/wp-content/uploads/sites/11/2025/05/lecture-5-3.pdf)
- [11] [https://www.scribd.com](https://www.scribd.com/document/728223980/Knowledge-based-Agents)
- [12] [https://www.geeksforgeeks.org](https://www.geeksforgeeks.org/machine-learning/knowledge-based-agents-in-ai/)
- [13] [https://www.linkedin.com](https://www.linkedin.com/pulse/how-knowledge-based-ai-agents-benefiting-companiesand-sachin-garg-6lwic)
- [14] [https://www.slideshare.net](https://www.slideshare.net/slideshow/knowledge-based-agents-in-artificial-intelligence-pptx/284524064)
- [15] [https://www.icertglobal.com](https://www.icertglobal.com/blog/guide-to-knowledge-based-agents-in-ai-architecture)
- [16] [https://www.icertglobal.com](https://www.icertglobal.com/blog/guide-to-knowledge-based-agents-in-ai-architecture)
- [17] [https://disi.unitn.it](https://disi.unitn.it/rseba/DIDATTICA/fai_2024/SLIDES/HANDOUTS-07-logical-agents.pdf)
- [18] [https://mindmapai.app](https://mindmapai.app/mind-mapping/knowledge-based-systems-and-environments)
- [19] [https://www.iosb.fraunhofer.de](https://www.iosb.fraunhofer.de/en/business-units/artificial-intelligence-autonomous-systems/fields-of-application/ai-assistance-systems/knowledge-based-hybrid-ai.html)
- [20] [https://www.humainelabs.com](https://www.humainelabs.com/blogs/agentic-ai-engineering/knowledge-based-agents-ais-intelligent-problem-solvers)
