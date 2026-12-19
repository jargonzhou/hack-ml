# > list Inductive Logic Programming languages or systems

Inductive Logic Programming (ILP) systems use [Prolog](https://link.springer.com/chapter/10.1007/978-981-96-0026-7_2) or [Answer Set Programming (ASP)](https://www.linode.com/docs/guides/logic-programming-languages/) as their core representation languages. Rather than inventing entirely standalone languages, ILP research has delivered diverse symbolic and neuro-symbolic learning systems grouped by their core technical paradigms: [1, 2, 3, 4, 5] 
## Modern & State-of-the-Art ILP Systems [4] 

* Popper: A modern ILP system combining [Prolog](https://github.com/logic-and-learning-lab/Popper) with Answer Set Programming (ASP). It relies on a "Learning from Failures" loop to scale up rule induction. [6, 7, 8, 9, 10] 
* ILASP: An acronym for Inductive Learning of Answer Set Programs. It learns non-monotonic logic programs containing normal, choice, hard, and weak constraints. [1, 2] 
* FastLAS: Optimized for fast learning from large datasets of answer sets. It overcomes traditional grounding bottlenecks in ASP-based learning. [1, 2, 11] 
* Metagol: A system based on Meta-Interpretive Learning (MIL). It supports predicate invention and recursive definitions via a meta-interpreter. [6, 12, 13, 14] 
* ∂ILP (Differentiable ILP): A neural-symbolic framework. It integrates first-order logic with gradient-based optimization to handle noisy or perceptual data. [2, 12, 15] 

## Classical & Foundational ILP Systems [4] 

* Aleph: A widely used, versatile system developed at Oxford. It uses Mode Directed Inverse Entailment to build hypotheses incrementally.
* PROGOL: A foundational system developed by Stephen Muggleton. It introduced inverse resolution and combined mode-directed induction with deductuve logic.
* FOIL: First Order Inductive Learner. It uses a top-down, greedy, information-gain approach similar to relational decision trees.
* Golem: An early, highly influential empirical ILP system. It utilizes Relative Least General Generalization (RLGG) to construct recursive rules.
* MIS: Model Inference System. It is one of the earliest interactive, incremental ILP systems created by Ehud Shapiro.
* TILDE: Top-down Induction of First-order Logical Decision Trees. It frames ILP as a relational data mining classification task. [1, 6, 16, 17, 18, 19, 20, 21] 

## Specialized & Relational Systems

* DL-Learner: A framework designed specifically for Semantic Web technologies. It learns concepts in Description Logics (OWL/RDF) rather than traditional Prolog clauses. [1, 22, 23, 24] 
* Claudien: A system focused on learning clausal theories. It discovers regularities and implicit properties rather than just classification rules. [1, 4, 20, 25] 
* Inthelex: An incremental theory learner. It applies multi-clause refinement loops on positive and negative examples. [1, 20] 

Would you like to explore Popper or ILASP setup instructions, or should we look into a concrete example of how a system learns a recursive rule like a family tree?

- [1] [https://en.wikipedia.org](https://en.wikipedia.org/wiki/Inductive_logic_programming)
- [2] [https://www.emergentmind.com](https://www.emergentmind.com/topics/inductive-logic-programming-ilp)
- [3] [https://link.springer.com](https://link.springer.com/chapter/10.1007/978-981-96-0026-7_2)
- [4] [https://en.wikipedia.org](https://en.wikipedia.org/wiki/List_of_programming_languages)
- [5] [https://arxiv.org](https://arxiv.org/html/2208.06652v4)
- [6] [https://link.springer.com](https://link.springer.com/article/10.1007/s10994-021-06089-1)
- [7] [https://github.com](https://github.com/logic-and-learning-lab/Popper)
- [8] [https://journals.sagepub.com](https://journals.sagepub.com/doi/10.1177/17248035251363178)
- [9] [https://arxiv.org](https://arxiv.org/abs/2005.02259)
- [10] [https://www.linode.com](https://www.linode.com/docs/guides/logic-programming-languages/)
- [11] [https://dl.acm.org](https://dl.acm.org/doi/full/10.1145/3704849)
- [12] [https://arxiv.org](https://arxiv.org/pdf/2112.15319)
- [13] [https://link.springer.com](https://link.springer.com/article/10.1007/s10994-019-05862-7)
- [14] [https://github.com](https://github.com/metagol/metagol)
- [15] [https://arxiv.org](https://arxiv.org/pdf/1309.2080)
- [16] [https://arxiv.org](https://arxiv.org/abs/2008.07912)
- [17] [https://www.cse.iitd.ac.in](https://www.cse.iitd.ac.in/~ashwin/work/machlearn/ilp/ilp.html)
- [18] [https://link.springer.com](https://link.springer.com/rwe/10.1007/978-0-387-30164-8_396)
- [19] [https://en.wikipedia.org](https://en.wikipedia.org/wiki/Inductive_programming)
- [20] [https://cit.iict.bas.bg](https://cit.iict.bas.bg/CIT_02/v2-1/27-36.pdf)
- [21] [https://www.jair.org](https://www.jair.org/index.php/jair/article/download/13507/26814/30883)
- [22] [https://www.researchgate.net](https://www.researchgate.net/figure/nductive-logic-programming-as-a-tool-in-the-database-design-cycle_fig1_221026085)
- [23] [https://www.mkbergman.com](https://www.mkbergman.com/904/listing-of-185-ontology-building-tools/)
- [24] [https://dl.acm.org](https://dl.acm.org/doi/abs/10.1017/S1471068410000268)
- [25] [https://notes.fringeling.com](https://notes.fringeling.com/OnTheFiveTribesOfMachineLearning/)


# > list the code repository of these languages or systems

The code repositories and distribution channels for the specified Inductive Logic Programming (ILP) languages and systems are structured below.
## Modern & State-of-the-Art ILP Systems

* Popper
* Repository: [logic-and-learning-lab/Popper on GitHub](https://github.com/logic-and-learning-lab/Popper)
   * Details: Active Python/Prolog environment leveraging the uv package manager. [1, 2] 
* ILASP (Inductive Learning of Answer Set Programs)
* Repository: [ilaspltd/ILASP-releases on GitHub](https://github.com/ilaspltd/ILASP-releases)
   * Details: Provides compiled static binaries for various operating systems alongside its PyLASP API layer. [3, 4, 5] 
* FastLAS
* Repository: [spike-imperial/FastLAS on GitHub](https://github.com/spike-imperial/FastLAS)
   * Details: Scalable ASP-driven ILP system maintained by the Spike Imperial group. [6, 7] 
* Metagol
* Repository: [metagol/metagol on GitHub](https://github.com/metagol/metagol)
   * Details: Pure Prolog implementation of Meta-Interpretive Learning (MIL). [8, 9] 
* ∂ILP (Differentiable Inductive Logic Programming)
* Repository: deepmind/differentiable-inductive-logic-programming on GitHub
   * Details: The original open-source TensorFlow implementation published by Google DeepMind.

------------------------------
## Classical & Foundational ILP Systems

* Aleph
* Repository: Available directly via the [SWI-Prolog Pack Registry](https://www.swi-prolog.org/pack/list?p=aleph).
   * Details: It can be installed directly in a Prolog terminal using pack_install(aleph). Historical source code files are hosted via the [University of Oxford Computer Science Department](https://www.cs.ox.ac.uk/activities/programinduction/Aleph/aleph.html). [9, 10] 
* PROGOL
* Repository: hosted on the [Imperial College London / Stephen Muggleton's site](https://www.doc.ic.ac.uk/~shm/progol.html).
   * Details: C-Progol source code distributions are traditionally maintained in academic web directories rather than GitHub.
* FOIL (First Order Inductive Learner)
* Repository: shmarlow/FOIL on GitHub (Modern mirror) / Historical files are on the [UCI Machine Learning Repository FTP](https://archive.ics.uci.edu/).
* Golem
* Repository: Maintained within the Academic ILP Source Archive hosted by the University of York.
* MIS (Model Inference System)
* Repository: Preserved in historical logic programming archives (such as the Weizmann Institute of Science logic repositories).
* TILDE
* Repository: Part of the ACE Data Mining System framework, accessible through the KU Leuven Declarative Languages and Artificial Intelligence lab.

------------------------------
## Specialized & Relational Systems

* DL-Learner
* Repository: dl-learner/dl-learner on GitHub
   * Details: A Java-based framework specifically optimized for learning OWL class expressions and Semantic Web rules.
* Claudien / Inthelex
* Repository: Distributed through European research institute project pages. Inthelex is primarily packaged within the LACAM (Laboratory for Knowledge Acquisition and Machine Learning) software archive at the University of Bari.

Are you looking to clone and compile one of these frameworks locally, or do you need help setting up the dependencies (like SWI-Prolog or Clingo) for a specific repository? [1, 11] 

- [1] [https://github.com](https://github.com/logic-and-learning-lab/Popper)
- [2] [https://github.com](https://github.com/logic-and-learning-lab/Popper)
- [3] [https://github.com](https://github.com/ilaspltd/ILASP-releases)
- [4] [https://github.com](https://github.com/marklaw/ILASP-releases/releases)
- [5] [https://www.ilasp.com](https://www.ilasp.com/download)
- [6] [https://github.com](https://github.com/spike-imperial/FastLAS)
- [7] [https://spike-imperial.github.io](https://spike-imperial.github.io/FastLAS/)
- [8] [https://github.com](https://github.com/metagol/metagol)
- [9] [https://github.com](https://github.com/logic-and-learning-lab/ilp-experiments)
- [10] [https://www.cs.ox.ac.uk](https://www.cs.ox.ac.uk/activities/programinduction/Aleph/aleph.html)
- [11] [https://spike-imperial.github.io](https://spike-imperial.github.io/FastLAS/installation.html)

# > what does answer set programming(ASP) mean?

Answer Set Programming (ASP) is a modern form of declarative logic programming oriented towards difficult (NP-hard) search and combinatorial optimization problems. [1, 2, 3, 4] 
Unlike traditional programming languages where you write instructions on how to solve a problem, in ASP you describe what the problem is, and a high-performance software solver automatically finds the solutions. [5, 6, 7] 
------------------------------
## How ASP Works
ASP translates your problem description into rules and constraints. [8] 

   1. The Program: You write down facts, rules, and conditions using a Prolog-like syntax.
   2. The Solver: A specialized software tool (like Clingo or DLV) processes your program.
   3. The Answer Sets: The solver outputs one or more "Answer Sets" (also called stable models). Each answer set represents a valid, complete solution to your problem. If the problem has no solution, the solver returns "unsat" (unsatisfiable). [9, 10, 11, 12, 13] 

------------------------------
## The Core Syntax: Rules and Constraints
ASP is built on three basic building blocks:
## 1. Facts (What you already know)

node(1).
node(2).
edge(1, 2).

## 2. Rules (Logical deductions)

path(X, Y) :- edge(X, Y).

(Read as: "There is a path from X to Y if there is an edge from X to Y.")
## 3. Constraints (What is absolutely forbidden) [14] 
Constraints have no "head" (the left side of the :- is empty). They tell the solver to discard any solution that violates the rule. [15, 16, 17] 

:- path(X, Y), broken(X).

(Read as: "It is impossible to have a path from X to Y if X is broken." If the solver finds a path starting at a broken node, it throws that solution away.)
## 4. Choice Rules (Generating options)
ASP uses choice rules to create a space of possibilities for the solver to explore. [18, 19] 

{ color(X, red); color(X, blue) } = 1 :- node(X).

(Read as: "For every node X, choose exactly 1 color: either red or blue.") [20] 
------------------------------
## Why is ASP used in Inductive Logic Programming (ILP)?
In ILP frameworks like Popper or ILASP, ASP acts as the "idea generator."
Instead of searching for a math solution like Sudoku, the ILP system uses ASP to search through thousands of potential Prolog code rules. ASP's powerful constraints allow the system to quickly rule out thousands of bad programming hypotheses instantly, making machine learning via logic highly efficient. [21] 
------------------------------
## What is ASP used for in the real world?
ASP excels at solving complex, constrained puzzle-like problems, including: [22] 

* Product Configuration: Dynamically building custom computers or cars based on customer constraints.
* Automated Scheduling: Assigning shifts to hospital nurses or timetables to university classrooms without conflicts.
* Robotic Planning: Mapping out the exact movements a warehouse robot must make to move boxes without colliding.
* Bioinformatics: Modeling complex metabolic pathways and gene networks. [23] 

Would you like to see a short, complete ASP program that solves a classic puzzle (like the Graph Coloring problem or Sudoku) to see it in action?

- [1] [https://indiaai.gov.in](https://indiaai.gov.in/article/understanding-answer-set-programming)
- [2] [https://iccl.inf.tu-dresden.de](https://iccl.inf.tu-dresden.de/web/Answer_Set_Programming/en)
- [3] [https://sat.inesc-id.pt](https://sat.inesc-id.pt/~mikolas/rcra17_asp.pdf)
- [4] [https://www.researchgate.net](https://www.researchgate.net/publication/276005972_Answer_Set_Solving_in_Practice)
- [5] [https://dl.acm.org](https://dl.acm.org/doi/book/10.5555/3379029)
- [6] [https://www.cs.uni-potsdam.de](https://www.cs.uni-potsdam.de/wv/publications/TEMP_dc/lpnmr/Javier17.pdf)
- [7] [https://www.chegg.com](https://www.chegg.com/homework-help/questions-and-answers/brad-thompson-73-concept-video-3a-creating-graphics-animation-google-samcpcengagecom-assig-q93199607)
- [8] [https://www.ida.liu.se](https://www.ida.liu.se/~TDDC17/info/slides/TDDC17_Le10_logic3b.pdf)
- [9] [https://www.researchgate.net](https://www.researchgate.net/publication/228850295_Knowledge_representation_reasoning_and_declarative_problem_solving_with_Answer_sets1)
- [10] [https://arxiv.org](https://arxiv.org/pdf/2212.06719)
- [11] [https://www.opentrain.ai](https://www.opentrain.ai/glossary/answer-set-programming/)
- [12] [https://ceur-ws.org](https://ceur-ws.org/Vol-3812/paper9.pdf)
- [13] [https://link.springer.com](https://link.springer.com/content/pdf/10.1007/978-3-319-63516-3_7.pdf)
- [14] [https://www.researchgate.net](https://www.researchgate.net/publication/276005972_Answer_Set_Solving_in_Practice)
- [15] [https://www.sciencedirect.com](https://www.sciencedirect.com/topics/computer-science/answer-set-programming)
- [16] [https://www.doc.ic.ac.uk](https://www.doc.ic.ac.uk/~ml1909/teaching/Unit7.pdf)
- [17] [https://ceur-ws.org](https://ceur-ws.org/Vol-1459/paper29.pdf)
- [18] [https://www.doc.ic.ac.uk](https://www.doc.ic.ac.uk/~ml1909/Law-M-2018-PhD-Thesis.pdf)
- [19] [https://scholarworks.calstate.edu](https://scholarworks.calstate.edu/downloads/5712mc924)
- [20] [https://www.sciencedirect.com](https://www.sciencedirect.com/science/article/pii/S0888613X20302012)
- [21] [https://www.doc.ic.ac.uk](https://www.doc.ic.ac.uk/~ml1909/teaching/Unit7.pdf)
- [22] [https://arxiv.org](https://arxiv.org/abs/2312.04249)
- [23] [https://www.opentrain.ai](https://www.opentrain.ai/glossary/answer-set-programming/)
