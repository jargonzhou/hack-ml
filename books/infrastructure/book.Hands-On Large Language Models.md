# Hands-On Large Language Models: Language Understanding and Generation/大型语言模型实战：语言理解与生成

- I. Understanding Language Models: 1-3/理解语言模型
  - answering the question: how do large langauge model work?
- II. Using Pretrained Language Models: 4-9/使用预训练语言模型
  - using large language models across a variety of use cases.
- III. Training and Fine-Tuning Language Models: 10-12/训练和微调语言模型
  - exploring the mutifaceted components of training and fine-tuning different types of large language models.

models
- representation models/表示模型
- generation models/生成模型

```shell
$ hf cache list
ID                           SIZE LAST_ACCESSED LAST_MODIFIED REFS
--------------------------- ----- ------------- ------------- ----
model/google/gemma-4-E4B-it 16.0G 3 hours ago   3 hours ago   main

Found 1 repo(s) for a total of 1 revision(s) and 16.0G on disk.
```

# 1. An Introduction to Large Language Models/大语言模型导论

- What Is Language AI?/什么是语言人工智能？
- A Recent History of Language AI/语言人工智能的近期历史
	- Representing Language as a Bag-of-Words/将语言表示为词袋模型
	- Better Representations with Dense Vector Embeddings/利用稠密向量嵌入获得更好的表示
  	- word2vec
	- Types of Embeddings/嵌入的类型
  	- document embeddings, sentence embeddings, word embeddings, token embeddings
	- Encoding and Decoding Context with Attention/利用注意力机制对上下文进行编码与解码
  	- RNN: decoder, encoder
  	- attention decoder
	- Attention Is All You Need
  	- Transformer
    	- encoder: self-attention, a feedforward NN
    	- decoder: masked self-attention, encoder attention, a feedforward NN
	- **Representation Models**: Encoder-Only Models/表示模型：纯编码器模型
  	- BERT
    	- masked language modeling
    	- used for transfer learning
	- **Generative Models**: Decoder-Only Models/生成模型：纯解码器模型
  	- GPT
    	- Transformer decoder, mased self-attention, feedforward NN
    - LLM 
	- The Year of Generative AI
  	- 2023
- The Moving Definition of a “Large Language Model”
- The Training Paradigm of Large Language Models/大语言模型的训练范式
  - langauge modeling/pretraining
  - file-tuning/post-training
- Large Language Model Applications: What Makes Them So Useful?
- Responsible LLM Development and Usage/负责任的大语言模型开发与使用
- Limited Resources Are All You Need
- Interfacing with Large Language Models/与大语言模型进行交互
	- Proprietary, Private Models/专有且私有的模型
	- Open Models/开放模型
	- Open Source Frameworks/开源框架
  	- llama.cpp, LangChain, Hugging Face Transformers, ...
- Generating Your First Text

# 2. Tokens and Embeddings/Token与嵌入

- LLM Tokenization
	- How Tokenizers Prepare the Inputs to the Language Model
	- Downloading and Running an LLM
	- How Does the Tokenizer Break Down Text?
	- Word Versus Subword Versus Character Versus Byte Tokens
  	- word token
  	- subword token
  	- character token
  	- byte token
	- Comparing Trained LLM Tokenizers
  	- factors: tokenization method, parameters and special tokens, training dataset 
  	- BERT base model (uncased) (2018)
  	- BERT base model (cased) (2018)
  	- GPT-2 (2019)
  	- Flan-T5 (2022)
  	- GPT-4 (2023)
  	- StarCoder2 (2024)
  	- Galactica
  	- Phi-3 (and Llama 2)
	- Tokenizer Properties
  	- tokenization methods
  	- tokenizer parameters: vocabulary size, special tokens, capitalization
  	- the domain of the data
- Token Embeddings/Token嵌入
	- A Language Model Holds Embeddings for the Vocabulary of Its Tokenizer
	- Creating Contextualized Word Embeddings with Language Models
- Text Embeddings (for Sentences and Whole Documents)/文本嵌入: 句子, 段落, 整篇文档
  - HF `sentence-transformers`, `SentenceTransformer("sentence-transformers/all-mpnet-base-v2")`
- Word Embeddings Beyond LLMs/大语言模型之外的词嵌入
	- Using pretrained Word Embeddings
  	- Gensim library: GloVe `glove-wiki-gigaword-50`, word2vec
	- The Word2vec Algorithm and Contrastive Training/Word2vec算法与对比训练
- Embeddings for Recommendation Systems/推荐系统中的嵌入
	- Recommending Songs by Embeddings
    - Playlist Dataset: This datasets are collected by Shuo Chen from Dept. of Computer Science, Cornell University. - https://www.cs.cornell.edu/~shuochen/lme/data_page.html
	- Training a Song Embedding Model

# 3. Looking Inside Large Language Models/探秘大语言模型内部

- An Overview of Transformer Models/Transformer模型概述
  - The Inputs and Outputs of a Trained Transformer LLM
    - prompt, generation
  - The Components of the Forward Pass
    - tokenizer: vocabulary token embeddings
    - stack of transformer blocks
    - LM head: token probability
      - heads attach to a stack of transformer blocks: sequence classification head, token classification head
  - Choosing a Single Token from the Probability Distribution (Sampling/Decoding)
    - the decoding strategy: choose a single token from the probability distribution
  - Parallel Token Processing and Context Size
  - Speeding Up Generation by Caching Keys and Values
    - cache the result of previous streams
  - Inside the Transformer Block
    - attention layer
      - attention head: for parallel processing
        - relevance scoring
          - query vecctor X key matrix -softmax-> relevance socres
        - combining information
          - relevance socres X value vector -sum-> result vector
    - feedforward layer
- Recent Improvements to the Transformer Architecture/Transformer架构的近期改进
  - More Efficient Attention
  - The Transformer Block
  - Positional Embeddings (RoPE)
  - Other Architectural Experiments and Improvements
    - A Survey of Transformers
    - Transformers in vision: A survey
    - Transformers in time series: A survey

```python
import torch
from transformers import AutoModelForCausalLM, AutoTokenizer, pipeline

# Load model and tokenizer
tokenizer = AutoTokenizer.from_pretrained("microsoft/Phi-3-mini-4k-instruct")

model = AutoModelForCausalLM.from_pretrained(
    "microsoft/Phi-3-mini-4k-instruct",
    device_map="cuda",
    torch_dtype="auto",
    trust_remote_code=True,
)

# Create a pipeline
generator = pipeline(
    "text-generation",
    model=model,
    tokenizer=tokenizer,
    return_full_text=False,
    max_new_tokens=50,
    do_sample=False,
)
```

Figure 3-4. A Transformer LLM is made up of a tokenizer, a stack of Transformer blocks, and a language modeling head.

Figure 3-30. The Transformer block of a 2024-era Transformer like Llama 3 features some tweaks like **pre-normalization** and **an attention optimized with grouped-query attention and rotary embeddings**.

Figure 3-32. Rotary embeddings are applied in the attention step, not at the start of the forward pass.

# 4. Text Classification/文本分类

- The Sentiment of Movie Reviews/电影评论的情感分析
  - https://huggingface.co/datasets/rotten_tomatoes
- Text Classification with **Representation Models**/利用表示模型进行文本分类
  - 2 flavors: use a task-specific model, or an embedding model
- Model Selection/模型选择
  - fit use case
  - langauge compatibility
  - architecture, size and performance
- Using a Task-Specific Model/使用任务特定模型
  - `cardiffnlp/twitter-roberta-base-sentiment-latest`
- Classification Tasks That Leverage **Embeddings**/利用嵌入的分类任务
  - Supervised Classification
    - HF `SentenceTransformer("sentence-transformers/all-mpnet-base-v2")`
  - What If We Do Not Have Labeled Data?
    - zero-shot classification
- Text Classification with **Generative Models**/利用生成模型进行文本分类
  - Using the Text-to-Text Transfer Transformer/T5
    - HF pipeline `text2text-generation` `google/flan-t5-small`
  - ChatGPT for Classification
    - https://openai.com/index/chatgpt/
      - instruction-tunning
      - preference-tuning
    - `gpt-3.5-turbo-0125` 

Figure 4-3. A foundation model is fine-tuned for specific tasks; for instance, to perform classification or generate general-purpose embeddings.

Figure 4-5. A timeline of common BERT-like model releases. These are considered foundation models and are mostly intended to be fine-tuned on a downstream task.

Figure 4-10. The feature extraction step and classification steps are separated.
- Figure 4-11. In step 1, we use the embedding model to extract the features and convert the input text to embeddings.
- Figure 4-12. Using the embeddings as our features, we train a logistic regression model on our training data.

Figure 4-13. In zero-shot classification, we have no labeled data, only the labels themselves. The zero-shot model decides how the input is related to the candidate labels.
- Figure 4-14. To embed the labels, we first need to give them a description, such as “a negative movie review.” This can then be embedded through sentence-transformers.
- Figure 4-16. After embedding the label descriptions and the documents, we can use cosine similarity for each label document pair

Figure 4-18. Prompt engineering allows prompts to be updated to improve the output generated by the model.

Figure 4-19. The T5 architecture is similar to the original Transformer model, a decoderencoder architecture.
- Figure 4-20. In the first step of training, namely pretraining, the T5 model needs to predict masks that could contain multiple tokens.
- Figure 4-21. By converting specific tasks to textual instructions, the T5 model can be trained on a variety of tasks during fine-tuning

# 5. Text Clustering and Topic Modeling/文本聚类与主题建模

- ArXiv’s Articles: Computation and Language/ArXiv文章：计算与语言
  - https://huggingface.co/datasets/MaartenGr/arxiv_nlp
- A Common Pipeline for Text Clustering/文本聚类的通用流水线
  - Embedding Documents: embedding model/嵌入模型
    - HF `SentenceTransformer("thenlper/gte-small")`
  - Reducing the Dimensionality of Embeddings: dimensionality reduction model/降维模型
    - PCA(Principal Component Analysis)
    - UMAP(Uniform Manifold Approximation and Projection)
      - `from umap import UMAP`
  - Cluster the Reduced Embeddings: cluster model/聚类模型
    - centroid-based algorithm: k-means
    - density-based algorithm: HDBSCAN(Hierarchical Density-Based Spatial Clustering of Applications with Noise)
      - `from hdbscan import HDBSCAN`
  - Inspecting the Clusters
- From Text Clustering to Topic Modeling/从文本聚类到主题建模
  - classic approach: latent Dirichlet allocation
  - **BERTopic**: A Modular Topic Modeling Framework
    - `from bertopic import BERTopic`
  - Adding a Special Lego Block
    - `from bertopic.representation import KeyBERTInspired`
    - `from bertopic.representation import MaximalMarginalRelevance`
  - The Text Generation Lego Block
    - `from bertopic.representation import TextGeneration`
    - `from bertopic.representation import OpenAI`
    - [datamapplot](https://github.com/TutteInstitute/datamapplots): Creating beautiful plots of data maps. DataMapPlot is a small library designed to help you make beautiful data map plots for inclusion in presentations, posters and papers.

Figure 5-1. Clustering unstructured textual data.

Figure 5-2. Topic modeling is a way to give meaning to clusters of textual documents.

A Common Pipeline for Text Clustering
- Figure 5-3. Step 1: We convert documents to embeddings using an embedding model.
- Figure 5-5. Step 2: The embeddings are reduced to a lower-dimensional space using dimensionality reduction.
- Figure 5-6. Step 3: We cluster the documents using the embeddings with reduced dimensionality.

Figure 5-9. Traditionally, topics are represented by a number of keywords but can take other forms.

BERTopic
- Figure 5-11. The first part of BERTopic’s pipeline is to create clusters of semantically similar documents.
- Figure 5-12. A bag-of-words counts the number of times each word appears inside a document.
- Figure 5-15. The second part of BERTopic’s pipeline is representing the topics: the calculation of the weight of term *x* in a class *c*.
- Figure 5-16. The full pipeline of BERTopic, roughly, consists of two steps, *clustering* and *topic representation*.
- Figure 5-17. The modularity of BERTopic is a key component and allows you to build your own topic model however you want.
- Adding a Special Lego Block
  - Figure 5-20. The reranker (representation) block sits on top of the c-TF-IDF representation.
- The Text Generation Lego Block
  - Figure 5-23. Use text generative LLMs and prompt engineering to create labels for topics from keywords and documents related to each topic.

# 6. Prompt Engineering/提示词工程

- Using Text Generation Models/使用文本生成模型
  - Choosing a Text Generation Model
  - Loading a Text Generation Model
    - HF `transformers`
    - Figure 6-2. The template Phi-3 expects when interacting with the model.
  - Controlling Model Output
    - parameters: `do_sample`, `temperature`, `top_p`, `top_k`
- Intro to Prompt Engineering/提示词工程简介
  - The Basic Ingredients of a Prompt
    - input
    - instruction, data
    - instruction, data, output indicators
    - more components...
  - Instruction-Based Prompting
    - Figure 6-9. Use cases for instruction-based prompting.
    - Figure 6-10. Prompt examples of common use cases. Notice how within a use case, the structure and location of the instruction can be changed.
- Advanced Prompt Engineering/高级提示词工程
  - The Potential Complexity of a Prompt
    - common components: persona, instruction, context, format, audience, tone, data
    - Figure 6-11. An example of a complex prompt with many components.
    - Figure 6-12. Iterating over modular components is a vital part of prompt engineering.
  - In-Context Learning: Providing Examples/上下文中学习
    - Figure 6-13. An example of a complex prompt with many components.
      - zero-shot prompt, one-shot prompt, few-shot prompt
  - Chain Prompting: Breaking up the Problem/提示词链
    - Figure 6-14. Using a description of a product’s features, chain prompts to create a suitable name, slogan, and sales pitch/销售宣传语.
- Reasoning with Generative Models/利用生成模型进行推理
  - Chain-of-Thought: Think Before Answering/思维链
    - Figure 6-15. Chain-of-thought prompting uses reasoning examples to persuade the generative model to use reasoning in its answer.
    - Figure 6-16. Chain-of-thought prompting without using examples. Instead, it uses the phrase “Let’s think step-by-step” to prime reasoning in its answer.
  - Self-Consistency: Sampling Outputs/自我一致性
    - Figure 6-17. By sampling from multiple reasoning paths, we can use majority voting to extract the most likely answer.
  - Tree-of-Thought: Exploring Intermediate Steps/思维树
    - Figure 6-18. By leveraging a tree-based structure, generative models can generate intermediate thoughts to be rated. The most promising thoughts are kept and the lowest are pruned.
    - emulate a conversation between multiple experts
- Output Verification/输出验证
  - Providing Examples
  - Grammar: Constrained Sampling
    - Guidance, Guardrails, LMQL
    - Figure 6-19. Use an LLM to check whether the output correctly follows our rules.
    - Figure 6-20. Use an LLM to generate only the pieces of information we do not know beforehand.
    - Figure 6-21. Constrain the token selection to only three possible tokens: “positive,” “neutral,” and “negative.”
    - illustration: `llama-cpp-python`
  - Fine-tuning: see [12. Fine-Tuning Generation Models](#12-fine-tuning-generation-models微调生成模型)

Daniel Kahneman. **Thinking, Fast and Slow**. Macmillan (2011)

# 7. Advanced Text Generation Techniques and Tools/高级文本生成技术与工具

- **Model I/O**: Loading Quantized Models with LangChain
  - *load and work with LLMs*
  - `from langchain import LlamaCpp`, `from langchain.chat_models import ChatOpenAI`
- **Chains**: Extending the Capabilities of LLMs/链：扩展大语言模型的能力
  - *connect methods and modules*
  - A Single Link in the Chain: Prompt Template
    - `from langchain import PromptTemplate`
    - `basic_chain = prompt | llm`
  - A Chain with Multiple Prompts
    - `from langchain import LLMChain`
    - `llm_chain = title | character | story`
- **Memory**: *Helping LLMs to Remember Conversations*/记忆：帮助大语言模型记住对话
  - Conversation Buffer
    - `from langchain.memory import ConversationBufferMemory`
  - Windowed Conversation Buffer
    - `from langchain.memory import ConversationBufferWindowMemory`
  - Conversation Summary
    - Figure 7-12. Instead of passing the conversation history directly to the prompt, we use another LLM to summarize it first.
    - `from langchain.memory import ConversationSummaryMemory`
- **Agents**: Creating a System of LLMs/智能体：构建大语言模型系统
  - *combine complex behavior with external tools*
  - The Driving Power Behind Agents: Step-by-step Reasoning
    - Figure 7-15. An example of a ReAct prompt template.
  - ReAct in LangChain
    - `from langchain.agents import load_tools, Tool`
    - `from langchain.agents import AgentExecutor, create_react_agent`

example framework: LangChain
- Figure 7-1. LangChain is a complete framework for using LLMs. It has modular components that can be chained together to allow for complex LLM systems.
  - Model I/O: prompts, LLMs, output parser
  - Memory: conversation memory, summarization
  - Retrieval: embeddings, documents, vector databases
  - Agents: autonomous, ReAct, converstation

# 8. Semantic Search and Retrieval-Augmented Generation/语义搜索与检索增强生成

- Overview of Semantic Search and RAG/语义搜索与RAG概述
  - Figure 8-1. Dense retrieval is one of the key types of semantic search, relying on the similarity of text embeddings to retrieve relevant results.
  - Figure 8-2. Rerankers, the second key type of semantic search, take a search query and a collection of results, and reorder them by relevance, often resulting in vastly improved results.
  - Figure 8-3. A RAG system formulates an answer to a question and (preferably) cites its information sources.
- Semantic Search with Language Models/利用语言模型进行语义搜索
  - Dense Retrieval/稠密检索
    - tool: Cohere API, FAISS
    - comparasion with keyword search algorithm: MB25 `from rank_bm25 import BM25Okapi`
    - chunking long texts
  - Reranking/重排序
    - Figure 8-14. LLM rerankers operate as part of a search pipeline with the goal of reordering a number of shortlisted search results by relevance.
    - https://docs.cohere.com/reference/rerank
    - https://www.sbert.net/
    - Figure 8-15. A reranker assigns a relevance score to each document by looking at the document and the query at the same time.
  - Retrieval Evaluation Metrics
    - MAP(Mean Average Precision)
    - nDCG(normalized discounted cumulative gain)
- Retrieval-Augmented Generation (RAG)/检索增强生成RAG
  - Figure 8-24. A basic RAG pipeline is made up of a search step followed by a grounded generation step where the LLM is prompted with the question and the information retrieved from the search step.
  - From Search to RAG
    - Figure 8-25. Generative search formulates answers and summaries at the end of a search pipeline while citing its sources (returned by the previous steps in the search system).
    - Figure 8-26. Find the most relevant information to an input prompt by comparing the similarities between embeddings. The most relevant information is added to the prompt before giving it to the LLM.
  - Example: Grounded Generation with an LLM API
  - Example: RAG with Local Models
    - `from langchain import LlamaCpp`
    - `from langchain.embeddings.huggingface import HuggingFaceEmbeddings`
    - `from langchain.vectorstores import FAISS`
    - `from langchain import PromptTemplate`
    - `from langchain.chains import RetrievalQA`
  - Advanced RAG Techniques
    - query rewriting
    - multi-query RAG
    - multi-hop RAG
    - query routing
  - RAG Evaluation
    - paper: Evaluating verifiability in generative search engines, 2023
    - tool: Ragas

# 9. Multimodal Large Language Models/多模态大语言模型

- Transformers for Vision/适用于计算机视觉的Transformer
  - Vision Transformer(ViT)
  - Figure 9-5. The main algorithm behind ViT. After patching the images and linearly projecting them, the patch embeddings are passed to the encoder and treated as if they were textual tokens.
- Multimodal Embedding Models/多模态嵌入模型
  - Figure 9-6. Multimodal embedding models can create embeddings for multiple modalities in the same vector space.
  - CLIP(Contrastive Language-Image Pre-training): Connecting Text and Images/对比语言-图像预训练
  - How Can CLIP Generate Multimodal Embeddings?
    - Figure 9-9. In the first step of training CLIP, both images and text are embedded using an image and text encoder, respectively.
    - Figure 9-10. In the second step of training CLIP, the similarity between the sentence and image embedding is calculated using cosine similarity.
    - Figure 9-11. In the third step of training CLIP, the text and image encoders are updated to match what the intended similarity should be. This updates the embeddings such that they are closer in vector space if the inputs are similar.
  - OpenCLIP
    - https://github.com/mlfoundations/open_clip
    - HF `from transformers import CLIPTokenizerFast, CLIPProcessor, CLIPModel`
    - model `openai/clip-vit-base-patch32`
- Making Text Generation Models Multimodal/让文本生成模型具备多模态能力
  - BLIP-2: Bridging the Modality Gap
    - Querying Transformer(Q-Former): connect a pretrained image decoder and a pretrained LLM
    - Figure 9-17. In step 1, representation learning is applied to learn representations for vision and language simultaneously. In step 2, these representations are converted to soft visual prompts to feed the LLM.
    - train Q-Former on 3 tasks
      - image-text constrastive learning
      - image-text matching
      - image-grounded text generation
  - Preprocessing Multimodal Inputs
    - `from transformers import AutoProcessor, Blip2ForConditionalGeneration`
    - model: `Salesforce/blip2-opt-2.7b`
  - Use Case 1: Image Captioning/图片说明
  - Use Case 2: Multimodal Chat-Based Prompting/多模态基于聊天的提示

# 10. Creating **Text Embedding Models**/构建文本嵌入模型

- Embedding Models/嵌入模型
- What Is Contrastive Learning?/什么是对比学习？
- SBERT
  - HF `sentence-transformers`
- Creating an Embedding Model/构建一个嵌入模型
  - Generating Contrastive Examples
    - dataset: the General Language Understanding Evaluation benchmark (GLUE)
  - Train Model
    - base word embedding model: `SentenceTransformer('bert-base-uncased')`
    - loss function: `from sentence_transformers import losses` `losses.SoftmaxLoss`
    - validator: `from sentence_transformers.evaluation import EmbeddingSimilarityEvaluator`
    - arguments: `from sentence_transformers.training_args import SentenceTransformerTrainingArguments`
    - trainer: `from sentence_transformers.trainer import SentenceTransformerTrainer`
  - In-Depth Evaluation
    - the Massive Text Embedding Benchmark (MTEB) `from mteb import MTEB`
  - Loss Functions
    - cosine similarity `losses.CosineSimilarityLoss`
    - multiple negatives ranking(MNR) loss `losses.MultipleNegativesRankingLoss`
- Fine-Tuning an Embedding Model/微调嵌入模型
  - Supervised
    - model: `SentenceTransformer('sentence-transformers/all-MiniLM-L6-v2')`
  - Augmented SBERT: augment your data
    - Figure 10-12. Augmented SBERT works through *training a cross-encoder* on a small **gold** dataset, then using that to label an **unlabeled** dataset to generate a larger **silver** dataset. Finally, both the gold and silver datasets are used to train the bi-encoder.
    - `from sentence_transformers.cross_encoder import CrossEncoder`
- Unsupervised Learning/无监督学习
  - TSDAE(Transformer-Based Sequential Denoising Auto-Encoder)
    - Figure 10-13. TSDAE randomly removes words from an input sentence that is passed through an encoder to generate a sentence embedding. From this sentence embedding, the original sentence is reconstructed.
    - `from sentence_transformers.datasets import DenoisingAutoEncoderDataset`
    - `SentenceTransformer(modules=[word_embedding_model, pooling_model])`
    - `losses.DenoisingAutoEncoderLoss`
  - Using TSDAE for Domain Adaptation/领域适配
    - adapative pretraining

# 11. Fine-Tuning **Representation Models** for Classification/微调表示模型以用于分类任务

- Supervised Classification/监督分类
  - Figure 11-3. The architecture of a task-specific model. It contains a pretrained representation model (e.g., BERT) with an additional classification head for the specific task.
  - Fine-Tuning a Pretrained BERT Model
    - the Rotten Tomatoes dataset
    - base model: `bert-base-cased`
  - Freezing Layers
    - `param.requires_grad = False`
- Few-Shot Classification/少样本分类
  - **SetFit**: Efficient Fine-Tuning with Few Training Examples
    - Figure 11-10. Step 1: sampling training data. We assume sentences within a class are similar and create positive pairs while sentences in different classes become negative pairs.
    - Figure 11-11. Step 2: Fine-tuning a SentenceTransformers model. Using contrastive learning, embeddings are learned from positive and negative sentence pairs.
    - Figure 11-12. Step 3: Training a classifier. The classifier can be any scikit-learn model or a classification head.
  - Fine-Tuning for Few-Shot Classification
    - `from setfit import SetFitModel`
    - `SetFitModel.from_pretrained("sentence-transformers/all-mpnet-base-v2")`
- Continued Pretraining with Masked Language Modeling(MLM)/利用掩码语言建模进行持续预训练
  - Figure 11-15. Instead of a two-step approach, we can add another step that continues to pretrain the pretrained model before fine-tuning it on the target task. Notice how the masks were filled with *abstract concepts* in 1 while they were filled with *movie-specific concepts* in 2.
  - Figure 11-17. Different methods for randomly masking tokens.
- Named-Entity Recognition/命名实体识别
  - Preparing Data for Named-Entity Recognition
    - the English version of the CoNLL-2003 dataset
  - Fine-Tuning for Named-Entity Recognition
    - HF `evaluate`: `import evaluate`

# 12. Fine-Tuning **Generation Models**/微调生成模型

- The Three LLM Training Steps/大语言模型训练的三大步骤
  - Pretraining/预训练
  - Supervised Fine-Tuning/有监督微调
  - Preference Tuning/偏好对齐微调
  - Figure 12-3. The three steps of creating a high-quality LLM.
- **Supervised Fine-Tuning**(SFT)/有监督微调SFT
  - Full Fine-Tuning/全量微调
    - Figure 12-6. Compared to language modeling (pretraining), full fine-tuning uses a smaller but labeled dataset.
    - Figure 12-7. Instruction data with instructions by a user and corresponding answers. The instructions can contain many different tasks.
  - Parameter-Efficient Fine-Tuning (PEFT)/参数高效微调
    - adapters/适配器
      - paper: Parameter-efficient transfer learning for NLP
      - Figure 12-8. Adapters add a small number of weights in certain places in the network that can be fine-tuned efficiently while leaving the majority of model weights frozen.
      - Figure 12-10. Adapters that specialize in specific tasks can be swapped into the same architecture (if they share the same original model architecture and weights).
    - Low-Rank Adaptation (LoRA)/低秩适配
      - Figure 12-11. LoRA requires only fine-tuning a small set of parameters that can be kept separately from the base LLM.
    - Compressing the model for (more) efficient training/压缩模型
      - Figure 12-16. Quantizing weights/量化权重 that are close to one another results in the same reconstructed weights thereby removing any differentiating factor.
      - QLoRA: a quantized version of LoRA
      - Figure 12-17. Blockwise quantization/块量化 can accurately represent weights in lower precision through quantization blocks.
- **Instruction Tuning** with QLoRA/利用QLoRA进行指令微调
  - running example: fine-tune TinyLlama `TinyLlama/TinyLlama-1.1BChat-v1.0` using QLoRA
  - Templating Instruction Data
    - the UltraChat dataset: `HuggingFaceH4/ultrachat_200k`
  - Model Quantization
    - https://github.com/bitsandbytes-foundation/bitsandbytes
    - `from transformers import AutoModelForCausalLM, AutoTokenizer, BitsAndBytesConfig`
  - LoRA Configuration
    - https://github.com/huggingface/peft
    - `from peft import LoraConfig, prepare_model_for_kbit_training, get_peft_model`
  - Training Configuration
  - Training
    - `from trl import SFTTrainer`
  - Merge Weights
    - `model.merge_and_unload()`: output model `TinyLlama-1.1B-qlora`
- Evaluating Generative Models/评估生成模型
  - Word-Level Metrics
    - perplexity困惑度, ROUGE, BLEU, BERTScore
  - Benchmarks
    - MMLU, GLUE, TruthfulQA, GSM8k, HellaSwag, HumanEval
  - Leaderboards
    - https://huggingface.co/spaces/open-llm-leaderboard/open_llm_leaderboard
  - Automated Evaluation
    - LLM-as-a-judge
  - Human Evaluation
    - Chatbot Arena: An Open Platform for Evaluating LLMs by Human Preference - https://arxiv.org/abs/2403.04132
- **Preference-Tuning**/**Alignment**/**RLHF**/偏好微调/对齐/基于人类反馈的强化学习
  - Figure 12-22. Use a preference evaluator (human or otherwise) to evaluate the quality of the generation.
  - Figure 12-23. Preference tuning methods update the LLM based on the evaluation score.
- **Automating Preference Evaluation** Using **Reward Models**/利用奖励模型自动化偏好评估
  - Figure 12-24. We train a reward model before fine-tuning the LLM.
  - Figure 12-25. The LLM becomes a reward model by replacing its language modeling head with a quality classification head.
  - The Inputs and Outputs of a Reward Model
    - give it a prompt and a generation
    - it outputs a single number indicating the preference/quality of that generation in response to that prompt
  - Training a Reward Model
    - Figure 12-30. The three stages of preference tuning: collecting preference data, training a reward model, and finally fine-tuning the LLM.
    - Proximal Policy Optimization (PPO)/近端策略优化
  - Training No Reward Model
    - Figure 12-32. Use the LLM itself as the reward model by comparing the output of a frozen model with the trainable model.
- Preference Tuning with **DPO**/直接偏好优化
  - running example: instruction-tuned TinyLlama `TinyLlama-1.1B-qlora`, align iwth DPO
  - Templating Alignment Data
    - https://huggingface.co/datasets/argilla/distilabel-intel-orca-dpo-pairs
  - Model Quantization
  - Training Configuration
    - `from trl import DPOConfig`
  - Training
    - `from trl import DPOTrainer`
    - `dpo_model.merge_and_unload()`: output model `TinyLlama-1.1B-dpo-qlora`

# See Also
* Tomas Mikolov et al. **Efficient estimation of word representations in vector space**. arXiv preprint arXiv:1301.3781 (2013).
* Dzmitry Bahdanau, Kyunghyun Cho, and Yoshua Bengio. **Neural machine translation by jointly learning to align and translate**. arXiv preprint arXiv:1409.0473 (2014). - attention
* Ashish Vaswani et al. **Attention is all you need**. Advances in Neural Information Processing Systems 30 (2017). - Transformer
* Designing Large Language Model Applications - https://www.oreilly.com/library/view/designing-large-language/9781098150495/
* Natural Language Processing with Transformers, Revised Edition
* The word2vec algorithm
  * [Efficient Estimation of Word Representations in Vector Space](https://arxiv.org/abs/1301.3781)
  * [The Illustrated Word2vec](https://jalammar.github.io/illustrated-word2vec/)
* noise-contrastive estimation: detect positive examples from randomly generated examples - https://proceedings.mlr.press/v9/gutmann10a/gutmann10a.pdf

tools
- Google Colab
- OpenAI
- Cohere
- Hugging Face
- scikit-learn

models
- representation models
  - BERT
- generative models
  - GPT
- Mamba - Albert Gu and Tri Dao. **Mamba: Linear-time sequence modeling with selective state spaces**. arXiv preprint arXiv:2312.00752 (2023).
- RWKV - Bo Peng et al. **RWKV: Reinventing RNNs for the transformer era**. arXiv preprint arXiv:2305.13048 (2023).
- Llama 2 - Hugo Touvron et al. **Llama 2: Open foundation and fine-tuned chat models**. arXiv preprint arXiv:2307.09288 (2023).
- Phi-3-mini - Marah Abdin et al. **Phi-3 technical report: A highly capable language model locally on your phone**. arXiv preprint arXiv:2404.14219 (2024). HF `microsoft/Phi-3-mini-4k-instruct`
- DeBERTa v3 - microsoft/deberta-v3-xsmall: with tokenizer microsoft/deberta-base

tokenizers
- https://huggingface.co/google-bert/bert-base-uncased - WordPiece
- https://huggingface.co/google-bert/bert-base-cased - WordPiece
- https://huggingface.co/openai-community/gpt2 - Byte pair encoding (BPE)
- https://huggingface.co/google/flan-t5-xxl - SentencePiece
- GPT-4 - Byte pair encoding (BPE)
- https://huggingface.co/bigcode/starcoder2-15b - Byte pair encoding (BPE)
- https://huggingface.co/facebook/galactica-1.3b - Byte pair encoding (BPE)
- https://huggingface.co/microsoft/Phi-3-mini-4k-instruct - Byte pair encoding (BPE)
- see also: https://huggingface.co/docs/transformers/tokenizer_summary

embeddings
- token embeddings
- contextualized word embeddings
  - microsoft/deberta-base
- text embeddings
  - sentence-transformers/all-mpnet-base-v2
- word embeddings
  - Gensim library: word2vec, GloVe - https://radimrehurek.com/gensim/
    - glove-wiki-gigaword-50

## Bonus Material
* https://github.com/HandsOnLLM/Hands-On-Large-Language-Models/tree/main/bonus

1. [**Hands-On Large Language Models**](https://www.amazon.com/Hands-Large-Language-Models-Understanding/dp/1098150961)
2. [How **Transformer LLMs** Work](https://www.deeplearning.ai/short-courses/how-transformer-llms-work/?utm_campaign=handsonllm-launch&utm_medium=partner)
3. [A Visual Guide to **Quantization**](https://newsletter.maartengrootendorst.com/p/a-visual-guide-to-quantization)
4. [A Visual Guide to **Mamba and State Space Models**](https://newsletter.maartengrootendorst.com/p/a-visual-guide-to-mamba-and-state)
5. [A Visual Guide to **Mixture of Experts** (MoE)](https://newsletter.maartengrootendorst.com/p/a-visual-guide-to-mixture-of-experts)
6. [The Illustrated **Stable Diffusion**](https://jalammar.github.io/illustrated-stable-diffusion/)
7. [A Visual Guide to **Reasoning LLMs**](https://newsletter.maartengrootendorst.com/p/a-visual-guide-to-reasoning-llms)
8. [The Illustrated **DeepSeek-R1**](https://newsletter.languagemodels.co/p/the-illustrated-deepseek-r1)
9. [A Visual Guide to **LLM Agents**](https://newsletter.maartengrootendorst.com/p/a-visual-guide-to-llm-agents)

