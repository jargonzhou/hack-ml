# > list search algorithms in AIMA

在经典教材《人工智能：一种现代的方法》（AIMA）中，**搜索算法（Search Algorithms）**主要集中在第三章（经典搜索）和第四章（超越经典搜索）。作者将搜索算法划分为三大核心类别：无信息搜索（盲目搜索）、有信息搜索（启发式搜索）以及局部搜索。 [1] 

以下是 AIMA 书中介绍的完整搜索算法分类列表：

## 1. 无信息搜索算法 (Uninformed Search / Blind Search) [2, 3] 
这类算法除了问题定义本身（初始状态、动作、转移模型、目标测试和路径代价）之外，没有任何关于状态空间的额外先验知识。

* 宽度优先搜索 (Breadth-First Search, BFS)
  * 机制：优先扩展最浅的未扩展节点，使用**先进先出（FIFO）**队列。
   * 特点：当路径代价是步骤数的非递减函数时，具有完备性和最优性。 [4] 
* 统一代价搜索 (Uniform-Cost Search, UCS)
  * 机制：优先扩展路径代价 g(n) 最低的节点，使用优先队列（Priority Queue）。
   * 特点：对任意单步代价均能保证最优性，常用于图搜索（如 Dijkstra 算法的变体）。 [5] 
* 深度优先搜索 (Depth-First Search, DFS)
  * 机制：优先扩展最深的未扩展节点，使用**后进先出（LIFO）**队列（栈）。
   * 特点：空间复杂度低，但在无限状态空间中不完备，且不具备最优性。
* 深度有限搜索 (Depth-Limited Search, DLS)
  * 机制：在 DFS 的基础上设定了一个硬性的最大深度限制 l，防止陷入无限深的路径。 [6, 7, 8] 
* 迭代加深深度优先搜索 (Iterative Deepening DFS, IDDFS)
  * 机制：结合了 BFS 的完备性与 DFS 的空间优势。通过逐层增加深度限制（$l = 0, 1, 2, \dots$）来反复运行 DLS。
   * 特点：书中强烈推荐的无信息搜索首选算法，适用于状态空间巨大且深度未知的场景。 [9] 
* 双向搜索 (Bidirectional Search)
  * 机制：同时从初始状态向前搜索，并从目标状态向后搜索，直到两个方向在中间相遇。
   * 特点：能将时间复杂度从 $\mathcal{O}(b^d)$ 显著降低至 $\mathcal{O}(b^{d/2})$。

------------------------------
## 2. 有信息搜索算法 (Informed Search / Heuristic Search) [10, 11] 
这类算法利用**启发式函数（Heuristic Function, h(n)）**来估计从当前节点到目标节点的距离，从而指导搜索方向，大幅提高效率。 [12, 13, 14, 15, 16] 

* 贪婪最佳优先搜索 (Greedy Best-First Search)
  * 机制：总是优先扩展估计距离目标最近的节点，即评估函数 f(n) = h(n)。
   * 特点：速度极快，但容易陷入死胡同，不完备且不是最优的。 [17, 18, 19] 
* $A^*$ 搜索算法 ($A^*$ Search)
  * 机制：综合考虑已付出的代价与未来的估计代价，评估函数为 f(n) = g(n) + h(n)。
   * 特点：当启发式函数满足**可采纳性（Admissible）或一致性（Consistent）**时，具备完备性和最优性。它是 AI 领域最著名的搜索算法。 [20, 21, 22] 
* 迭代加深 $A^*$ 搜索 (Iterative Deepening $A^*$, IDA)*
  * 机制：将迭代加深的思想应用于 $A^*$。每一轮迭代的限制不再是“深度”，而是 f 代价的阈值。
   * 特点：解决了 $A^*$ 算法在处理庞大状态空间时内存容易爆满的问题。 [23, 24] 
* 简化内存受限 $A^*$ 搜索 (Simplified Memory-Bounded $A^*$, SMA)*
  * 机制：在可用的内存范围内运行 $A^*$。当内存满时，它会丢弃 f 值最差的旧节点，但会在父节点中记录被丢弃子树的估值。

------------------------------
## 3. 局部搜索算法 (Local Search Algorithms)
前两类算法关注的是找到通往目标的“路径”；而局部搜索关注的是**“目标状态本身”**。它不保留搜索树，只在内存中维护当前的一个或多个状态，非常节省空间。

* 爬山法 (Hill-Climbing Search / 贪婪局部搜索)
  * 机制：不断向邻居状态中“值更高”（或代价更低）的方向移动。
   * 局限：极易陷入局部最大值（Local Maxima）、山脊（Ridges）和高原（Plateaux）。 [25, 26] 
* 模拟退火算法 (Simulated Annealing)
  * 机制：结合爬山法和随机走步。初期以一定概率接受“更差”的状态以跳出局部最优，随着“温度”参数下降，逐渐稳定在全局最优。
* 局部束搜索 (Local Beam Search)
  * 机制：在内存中同时追踪 k 个状态。每一轮生成这 k 个状态的所有邻居，然后只保留其中最优秀的 k 个。 [27] 
* 遗传算法 (Genetic Algorithms, GA)
  * 机制：局部束搜索的一种随机变体。模拟自然界进化，通过选择（Selection）、**交叉/有性繁殖（Crossover）和突变（Mutation）**来演化出最优状态。 [28] 

------------------------------
## 代码实现提示
正如前文提到的官方代码库，上述所有算法都可以在 aima-python 仓库的 search.py 中找到对应的面向对象实现。
如果你想针对其中某一个算法进行深入探讨，我们可以推演它的时间/空间复杂度，或者讨论 $A^*$ 算法中**可采纳启发式函数（Admissible Heuristics）**的构造方法。你想深入了解哪一个？ [29, 30, 31, 32] 

- [1] [https://link.springer.com](https://link.springer.com/article/10.1186/s42269-024-01274-3)
- [2] [https://ijcsmc.com](https://ijcsmc.com/docs/papers/July2021/V10I7202119.pdf)
- [3] [https://n.stucor.in](https://n.stucor.in/semester/STUCOR_CS3491-SM.pdf)
- [4] [https://www.studeersnel.nl](https://www.studeersnel.nl/nl/document/tilburg-university/introduction-to-ai-1/artificial-intelligence-a-modern-approach-chapter-3/17495313)
- [5] [https://medium.com](https://medium.com/@ayoadeakin234/artificial-intelligence-week-3-3e830f776b7a)
- [6] [https://medium.com](https://medium.com/nerd-for-tech/ai-search-algorithms-with-examples-54772c6d973a)
- [7] [https://medium.com](https://medium.com/ai-simplified-in-plain-english/ai-search-algorithms-uninformed-vs-informed-search-explained-with-real-world-examples-1e73ea9d5905)
- [8] [https://medium.com](https://medium.com/@saehwanpark/reviewing-aima-featuring-rust-2-uninformed-search-539ce93dec63)
- [9] [https://iipseries.org](https://iipseries.org/assets/docupload/rsl2024FD7C5F18FC6A6D5.pdf)
- [10] [https://cis.temple.edu](https://cis.temple.edu/~pwang/5603-AI/Lecture/02-Searching.htm)
- [11] [https://ijcsmc.com](https://ijcsmc.com/docs/papers/July2021/V10I7202119.pdf)
- [12] [https://www.upgrad.com](https://www.upgrad.com/blog/all-about-informed-search-in-artificial-intelligence/)
- [13] [https://dilipkumar.medium.com](https://dilipkumar.medium.com/a-search-algorithm-89cf5dd66c90)
- [14] [https://memgraph.github.io](https://memgraph.github.io/networkx-guide/algorithms/shortest-path/a-star-search/)
- [15] [https://ijcsmc.com](https://ijcsmc.com/docs/papers/June2019/V8I6201905.pdf)
- [16] [https://www.scribd.com](https://www.scribd.com/document/698728672/informed-search)
- [17] [https://towardsdatascience.com](https://towardsdatascience.com/ai-search-algorithms-a-deep-dive-into-the-most-popular-ones-2760679368bb/)
- [18] [https://cse.iitkgp.ac.in](https://cse.iitkgp.ac.in/~abhij/course/theory/AI/Autumn23/slides/AI04-InformedSearch.pdf)
- [19] [https://yahya-gilany.com](https://yahya-gilany.com/articles/intro-to-ml)
- [20] [https://ais.informatik.uni-freiburg.de](http://ais.informatik.uni-freiburg.de/teaching/ss12/ki/slides/ai04_informed_search_methods_handout.pdf)
- [21] [https://medium.com](https://medium.com/@ayoadeakin234/artificial-intelligence-week-4-260c9bc632b8)
- [22] [https://www.scribd.com](https://www.scribd.com/document/863381947/IA1-Question-Bank-IA1-AIDS-1-Feb-2025)
- [23] [https://pythongeeks.org](https://pythongeeks.org/popular-search-algorithms-in-ai/)
- [24] [https://www.jarrar.info](http://www.jarrar.info/courses/AI/Jarrar.LectureNotes.Ch4.LocalSearch.pdf)
- [25] [https://www.cs.cmu.edu](https://www.cs.cmu.edu/~15281-s23/coursenotes/localsearch/index.html)
- [26] [https://www.scribd.com](https://www.scribd.com/document/723540463/AI-UNIT2-QB)
- [27] [https://medium.com](https://medium.com/@sweetyleah0/beyond-classical-search-local-search-hill-climbing-and-genetic-algorithms-2447c2483cbc)
- [28] [https://search.proquest.com](https://search.proquest.com/openview/de34c10fd15e458e780707eaf63618b0/1?pq-origsite=gscholar&cbl=2031963)
- [29] [https://www.theknowledgeacademy.com](https://www.theknowledgeacademy.com/blog/search-algorithm/)
- [30] [https://www.slideshare.net](https://www.slideshare.net/slideshow/algorithms-lecture-6-searching-algorithms/82520838)
- [31] [https://medium.com](https://medium.com/@angadi.saa/heuristics-in-ai-the-art-of-good-enough-solutions-845eacf81698)
- [32] [https://favtutor.com](https://favtutor.com/blogs/searching-algorithms)

# > list embedding vector search methods in AI RAG

在检索增强生成（RAG, Retrieval-Augmented Generation）系统中，向量检索（Embedding Vector Search）是连接“用户问题”与“私有知识库”的核心纽带。它的目标是在海量的高维向量空间中，快速找出与查询向量（Query Vector）最相似的文本片段向量。 [1, 2, 3, 4, 5] 
根据工业界与学术界的演进，RAG 中的向量检索方法主要分为以下四大类：
## 1. 基础距离度量 (Distance Metrics)
这是所有检索算法的最底层数学依据，用于量化两个高维向量之间的“相似程度”。

* 余弦相似度 (Cosine Similarity)
  * 机制：计算两个向量夹角的余弦值，只关注方向而不关注向量的绝对长度。
   * 特点：RAG 中最常用，非常适合文本嵌入向量（因为文本长度不同会导致向量长度不同）。 [6, 7] 
* 点积 / 内积 (Dot Product / Inner Product, IP)
  * 机制：两个向量对应坐标相乘并求和。
   * 特点：如果向量已经过归一化（L2 Normalized），点积在数学上等价于余弦相似度，且计算速度极快。
* 欧氏距离 (欧几里得距离 / L2 Distance)
  * 机制：计算多维空间中两点之间的直线距离。
   * 特点：对向量的绝对大小（模长）非常敏感，数值越小表示越相似。

------------------------------
## 2. 近似最近邻搜索算法 (ANN - Approximate Nearest Neighbor)
在大规模 RAG（如数百万文档片段）中，挨个计算距离的精确搜索（Brute-force / Flat）速度极慢（复杂度 O(N)）。因此，工业界向量数据库普遍采用 ANN 算法，牺牲极小的精度换取数十倍的速度提升（复杂度降低至 $O(\log N)$）。 [8] 

* 基于图的算法 (Graph-based)：HNSW (Hierarchical Navigable Small World)
  * 机制：将向量连接成多层图结构。顶层图稀疏，用于快速“大步跳跃”定位大方向；底层图稠密，用于“小步微调”锁定精确位置（类似于跳表 Skip List 思想）。
   * 特点：目前 RAG 向量数据库（如 Milvus, Pinecone, Qdrant）最主流、性能最好的算法。检索速度极快，召回率高，但内存占用较大。 [9, 10, 11, 12, 13] 
* 基于倒排索引的算法 (Inversion-based)：IVF (Inverted File Index)
  * 机制：使用 K-Means 聚类算法将整个向量空间划分为 K 个簇（聚类中心）。检索时，先找出与查询向量最近的几个簇，然后只在这几个簇内进行详细搜索。
   * 特点：内存占用小，创建索引速度快，但如果参数设置不当（如扫描的簇太少），容易漏掉正确答案（召回率下降）。 [14] 
* 基于树的算法 (Tree-based)：ANNOY / KD-Tree
  * 机制：用超平面不断将向量空间二分切割，构建出一棵多维搜索树。
   * 特点：静态索引表现好，支持将索引映射到磁盘以节省内存，但不支持动态插入新向量，在 RAG 动态知识库更新时较少使用。 [15, 16, 17, 18, 19] 
* 基于量化的算法 (Quantization-based)：PQ (Product Quantization)
  * 机制：将高维向量切分成多个低维子向量，并对子向量进行聚类和编码（压缩）。通过查表代替高维浮点数计算。
   * 特点：极致的内存压缩器。能将内存占用减少到原来的几分之一甚至十几分之一，常与 IVF 结合使用（IVF-PQ）。 [20, 21, 22] 

------------------------------
## 3. RAG 特有的高级向量检索策略 (Advanced RAG Retrieval Strategies) [23, 24] 
单纯的“一问查一答”往往效果不佳，现代高级 RAG 围绕向量检索衍生出了工程化的检索变体： [25, 26, 27] 

* 多向量检索 (Multi-Vector Retriever / Parent-Child Retrieval)
  * 机制：将一个长文档切分为大段（Parent Chunk）和小段（Child Chunk）。只对更细腻的小段提取向量并进行检索，但检索命中后，真正喂给大模型的则是其对应的、上下文更完整的长段。 [28, 29] 
* 稠密-稀疏混合检索 (Hybrid Search)
  * 机制：向量检索（稠密向量，理解语义） 与 传统传统文本检索（稀疏向量，如 BM25，匹配精准关键词） 结合。两路检索同时进行，再通过 RRF（倒排倒数融合） 算法合并结果。
   * 特点：解决向量检索容易漏掉特定专有名词、产品型号、单号等硬匹配信息的痛点。 [30, 31, 32] 
* 假设性文档嵌入 (HyDE - Hypothetical Document Embeddings)
  * 机制：先让大模型根据用户问题生成一个“假设性（可能包含错误事实）的回答”，然后用这个假设性回答的向量去知识库里检索。
   * 特点：将“问题-答案”的跨域检索，转化为“答案-答案”的同域检索，大幅提高语义相关性。 [33, 34] 
* 句子窗口检索 (Sentence Window Retrieval)
  * 机制：对单条句子进行向量化和检索。一旦命中某句话，自动向前和向后扩展其周围的 N 句话作为上下文一起提交。 [35] 

------------------------------
## 4. 检索后处理 (Post-Retrieval / Re-ranking)
在向量检索完成后，通常还会有一步至关重要的过滤和精细化排序方法：

* 交叉编码器重排 (Cross-Encoder Re-ranking)
  * 机制：向量检索（双编码器 Bi-Encoder）速度快但损失了部分交互语义。检索出 Top-K 个结果后，引入一个重排模型（Reranker，如 BAAI/bge-reranker），将用户问题和检索结果两两拼接，进行全注意力机制（Full Attention）的深度计算。
   * 特点：RAG 落地必用技术。能将最相关的知识精准排在最前面，有效缓解大模型“迷失在中间（Lost in the Middle）”的现象。 [36, 37, 38, 39, 40] 

------------------------------
如果你正在搭建自己的 RAG 系统，我们可以探讨如何根据你的**数据量级（如十万级 vs 千万级）和服务器配置（如是否纯 CPU 运行）**来挑选最合适的向量数据库索引方案。你想了解哪种具体组合？ [41] 

- [1] [https://www.btelligent.com](https://www.btelligent.com/en/blog/text-embeddings-vector-search)
- [2] [https://milvus.io](https://milvus.io/ai-quick-reference/what-is-vector-searchs-role-in-generative-ai)
- [3] [https://www.newline.co](https://www.newline.co/@Dipen/top-rag-techniques-that-transforms-ai-with-knowledge-graph--6f664177)
- [4] [https://pub.towardsai.net](https://pub.towardsai.net/is-this-the-future-of-financial-analysis-rag-multi-agent-systems-explained-cc43c1a269f9)
- [5] [https://www.descope.com](https://www.descope.com/blog/post/rebac-rag)
- [6] [https://composio.dev](https://composio.dev/content/understanding-retrieval-augmented-generation-rag-ai)
- [7] [https://pub.towardsai.net](https://pub.towardsai.net/mcp-agents-vs-classic-rag-rethinking-retrieval-for-internal-chatbots-9502edcde85f)
- [8] [https://medium.com](https://medium.com/@tahirbalarabe2/retrieval-vs-cache-augmented-generation-for-language-models-e9e79c664e07)
- [9] [https://levelup.gitconnected.com](https://levelup.gitconnected.com/breaking-through-rag-bottlenecks-azure-ai-search-takes-you-to-advanced-rag-4a270bb78f95)
- [10] [https://www.worldscientific.com](https://www.worldscientific.com/doi/full/10.1142/S0218194026500130)
- [11] [https://medium.com](https://medium.com/@adnanmasood/hybrid-retrieval-augmented-generation-systems-for-knowledge-intensive-tasks-10347cbe83ab)
- [12] [https://medium.com](https://medium.com/@ivavrtaric/inside-a-custom-vector-search-engine-30011dca5aa7)
- [13] [https://medium.com](https://medium.com/the-software-frontier/vector-databases-foundations-function-and-the-future-of-ai-retrieval-954d7857c5f6)
- [14] [https://milvus.io](https://milvus.io/blog/understanding-ivf-vector-index-how-It-works-and-when-to-choose-it-over-hnsw.md)
- [15] [https://medium.com](https://medium.com/@zilliz_learn/top-5-open-source-vector-search-engines-a-comprehensive-comparison-guide-for-2025-ddd0c6c69894)
- [16] [https://www.velodb.io](https://www.velodb.io/glossary/what-is-approximate-nearest-neighbor-search)
- [17] [https://www.analyticsvidhya.com](https://www.analyticsvidhya.com/blog/2024/06/ann-algorithms-in-vector-databases/)
- [18] [https://www.alibabacloud.com](https://www.alibabacloud.com/blog/601793)
- [19] [https://www.prompthub.us](https://www.prompthub.us/blog/retrieval-augmented-generation-vs-cache-augmented-generation)
- [20] [https://arxiv.org](https://arxiv.org/html/2511.16681v1)
- [21] [https://gagan-mehta.medium.com](https://gagan-mehta.medium.com/understanding-vector-dbs-indexing-algorithms-ce187dca69c2)
- [22] [https://medium.com](https://medium.com/@yashwanths_29644/retrieval-augmented-generation-rag-08-advanced-indexing-methods-for-vector-search-156dfacdd79e)
- [23] [https://blog.searce.com](https://blog.searce.com/unlocking-the-power-of-llm-rag-discover-naive-advanced-and-modular-retrieval-augmented-6922b353d8d3)
- [24] [https://medium.com](https://medium.com/@amitvsolutions/boost-your-ai-models-a-hands-on-guide-to-rag-and-mcp-809225be469a)
- [25] [https://notes.kodekloud.com](https://notes.kodekloud.com/docs/AWS-Certified-AI-Practitioner/Applications-of-Foundation-Models/Retrieval-Augmented-Generation-RAG-and-its-uses/page)
- [26] [https://kuriko-iwai.medium.com](https://kuriko-iwai.medium.com/a-technical-roadmap-to-rag-architectures-and-decision-logic-2026-edition-507fb22083d1)
- [27] [https://www.linkedin.com](https://www.linkedin.com/posts/rathanuday_rag-has-evolved-using-a-single-vector-database-activity-7451901925270396928-rByc)
- [28] [https://docs.anyscale.com](https://docs.anyscale.com/rag/quality-improvement/data-ingestion-strategies)
- [29] [https://medium.com](https://medium.com/@ThinkingLoop/rag-chunking-9-strategies-that-stop-lost-context-b4777df4c908)
- [30] [https://www.infoq.com](https://www.infoq.com/presentations/ai-precision-rag-agents/)
- [31] [https://medium.com](https://medium.com/@tam.tamanna18/how-contextual-retrieval-and-hybrid-search-enhance-retrieval-augmented-generation-rag-65d48b40acef)
- [32] [https://towardsdatascience.com](https://towardsdatascience.com/rag-with-hybrid-search-how-does-keyword-search-work/)
- [33] [https://pub.towardsai.net](https://pub.towardsai.net/the-complete-guide-to-rag-systems-f550f871d793)
- [34] [https://levelup.gitconnected.com](https://levelup.gitconnected.com/building-a-scalable-production-grade-agentic-rag-pipeline-1168dcd36260)
- [35] [https://mykin.ai](https://mykin.ai/resources/why-kins-memory-needs-more-than-rag)
- [36] [https://www.intuz.com](https://www.intuz.com/blog/advanced-rag-techniques)
- [37] [https://medium.com](https://medium.com/@kiranvutukuri/98-re-ranking-techniques-in-rag-cross-encoders-and-beyond-656baed58f98)
- [38] [https://www.linkedin.com](https://www.linkedin.com/pulse/walkthrough-production-rag-pipeline-artem-antonenko-8j8te)
- [39] [https://medium.com](https://medium.com/@LocalSage/building-a-fully-local-agentic-rag-system-with-langgraph-qdrant-ollama-langfuse-074ef61fcad9)
- [40] [https://medium.com](https://medium.com/@csakash03/mastering-re-ranking-for-superior-llm-rag-retrieval-a-comprehensive-guide-931daf0c68f7)
- [41] [https://learn.microsoft.com](https://learn.microsoft.com/en-gb/answers/questions/2239952/optimizing-rag-dynamic-query-routing-for-multi-sou)
