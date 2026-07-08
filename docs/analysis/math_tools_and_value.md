# 偏差分析研究：数学方法、工具栈、建模体量与学术价值分析

> 早期分析笔记。用于在研究方向锁定前建立"武器库地图"。
> 创建：2026-07-06

---

## 1. 可能涉及的数学公式与方法

### A. 时序异常 / SPC

**Shewhart 控制图**

$$
\text{UCL} = \mu + 3\sigma, \quad \text{LCL} = \mu - 3\sigma
$$

**CUSUM**（双侧累加和）

$$
S_t^{+} = \max\left(0,\ S_{t-1}^{+} + (x_t - \mu_0 - k)\right), \quad
S_t^{-} = \min\left(0,\ S_{t-1}^{-} + (x_t - \mu_0 + k)\right)
$$

报警条件 $|S_t^{\pm}| > h$，其中 $k = \delta/2$ 为参考偏移。

**EWMA**（指数加权移动平均）

$$
z_t = \lambda x_t + (1-\lambda) z_{t-1}, \quad
\sigma_{z_t}^{2} = \sigma^{2}\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2t}\right]
$$

**Hotelling $T^2$**（多变量）

$$
T^2 = n(\bar{x} - \mu_0)^{\top}\Sigma^{-1}(\bar{x} - \mu_0)
$$

序贯版为 MEWMA。

**Isolation Forest 异常分**

$$
s(x, n) = 2^{-\frac{\mathbb{E}[h(x)]}{c(n)}}
$$

其中 $h(x)$ 为孤立路径长度，$c(n)$ 为二叉搜索树归一化因子。

**变点检测**

- CUSUM 似然比：$\sum_{t} \log \frac{p_{\theta_1}(x_t)}{p_{\theta_0}(x_t)}$
- PELT 目标：$\min \sum_{k} \left[C(y_{s_k:t_k}) + \beta\right]$
- 贝叶斯在线变点：$P(r_t \mid x_{1:t}) \propto \sum_{r_{t-1}} P(r_t \mid r_{t-1}) P(x_t \mid r_{t-1}, x_{1:t-1})$

**深度时序方法**

- Autoencoder 重建损失（MSE / DTW）
- Anomaly Transformer 的 association discrepancy
- TranAD 的对抗重建

---

### B. 根因 / 因果归因

**结构因果模型（SCM）**

$$
X_i = f_i(\text{PA}_i, U_i)
$$

**do 演算**

$$
P(Y \mid do(X=x)) = \sum_{z} P(Y \mid X=x, z)\, P(z)
$$

**PC 算法**：基于条件独立性检验 $X \perp\!\!\!\perp Y \mid Z$ 的边删除，逐步从完全图收缩为 DAG 骨架。

**NOTEARS**（连续优化因果图）

$$
\min_{W} \mathcal{L}(W; X) + \lambda \|W\|_1 \quad \text{s.t.}\ h(W) = \text{tr}\!\left(e^{W \circ W}\right) - d = 0
$$

其中 $h(W)$ 为无环性约束。

**Granger 因果**（时序）

非受限 VAR 与受限 VAR 的 $F$ 检验：

$$
F = \frac{(RSS_r - RSS_u)/p}{RSS_u / (T - 2p - 1)}
$$

**Shapley 归因**

$$
\phi_i = \sum_{S \subseteq N \setminus \{i\}} \frac{|S|!\,(|N|-|S|-1)!}{|N|!}\left[v(S \cup \{i\}) - v(S)\right]
$$

**反事实**：$Y_x(u)$，识别条件为 backdoor 或 front-door 准则。

---

### C. 流程挖掘

**Petri 网**：$\langle P, T, F, W, M_0 \rangle$，可达性与不变量分析。

**Conformance checking（对齐代价）**

$$
\min_{\gamma \in \Gamma(\sigma, N)} \sum_{m \in \gamma} \kappa(m)
$$

其中 $\Gamma(\sigma, N)$ 为轨迹 $\sigma$ 与模型 $N$ 的所有对齐，$\kappa(m)$ 为单步移动代价。

**Token replay 指标**

- missing tokens, remaining tokens, consumed tokens, produced tokens
- 适配度 $f = 1 - \frac{1}{2}\left(\frac{m}{c} + \frac{r}{p}\right)$

**Trace 距离**

- Earth Mover's Distance：$d_{\text{EMD}}(\sigma_1, \sigma_2) = \inf_{\gamma \in \Pi} \sum c_{ij}\gamma_{ij}$
- Levenshtein 编辑距离

---

### D. LLM 驱动的偏差分析

**Self-consistency**

$$
\hat{y} = \arg\max_{y} \sum_{i=1}^{n} \mathbb{1}[y_i = y]
$$

**ReAct**：思想-动作-观察循环

$$
a_t \sim \pi\!\left(a \mid s_t, \text{thought}_t\right)
$$

**检索增强（BM25 / 稠密）**

$$
\text{BM25}(q, d) = \sum_{t \in q} \text{IDF}(t) \cdot \frac{f(t, d)(k_1+1)}{f(t,d) + k_1\!\left(1 - b + b\frac{|d|}{\bar{|d|}}\right)}
$$

稠密：$\text{sim}(q, d) = \frac{\phi(q)^{\top}\phi(d)}{\|\phi(q)\|\,\|\phi(d)\|}$

**置信度校准**（温度缩放）

$$
p_i = \frac{\exp(z_i / T)}{\sum_j \exp(z_j / T)}
$$

**评估**：top-$k$ accuracy、faithfulness（植入扰动后归因是否变化）、plausibility（与人类标注一致率）。

---

### E. 跨角度共用

- **贝叶斯推断**：$P(\theta \mid D) \propto P(D \mid \theta)\, P(\theta)$
- **KL 散度**：$D_{\text{KL}}(p \| q) = \sum_x p(x) \log \frac{p(x)}{q(x)}$
- **互信息**：$I(X; Y) = D_{\text{KL}}\!\left(P(X,Y) \| P(X)P(Y)\right)$
- **图论**：邻接矩阵、PageRank 节点重要性 $PR(i) = \frac{1-d}{N} + d \sum_{j \to i} \frac{PR(j)}{L(j)}$
- **最优传输**：用于分布偏差与 trace 距离

---

## 2. 工具栈

| 类别 | 推荐工具 | 备注 |
| --- | --- | --- |
| 数据科学核心 | numpy / pandas / scipy / scikit-learn | 基础 |
| 时序/异常 | statsmodels, tslearn, stumpy, pyod, alibi-detect, ruptures, river | stumpy 是矩阵剖面；pyod 含 50+ 异常算法 |
| 因果发现 | causal-learn (CMU), dowhy (MS), causalnex (QB), gCastle (华为), cdt | causal-learn 含 PC/FCI/GES；causalnex 含 NOTEARS |
| 流程挖掘 | PM4Py, ProM, Disco | PM4Py 是 Python 主力 |
| LLM/Agent | Anthropic/OpenAI SDK, DSPy, outlines/guidance | 直接用 SDK 即可，不必 langchain |
| 可视化 | matplotlib, seaborn, plotly, graphviz, networkx | 因果图用 graphviz/networkx |
| 配置/追踪 | hydra, MLflow / W&B, DVC | hydra 适合配置组合搜索 |
| 文献 | Zotero + Better BibTeX | 与 `02_literature/refs.bib` 双向同步 |
| 写作 | Quarto, Pandoc, LaTeX, Overleaf | Quarto 可 markdown → 论文 |

**最小起步集**：numpy / pandas / sklearn / statsmodels / pyod / causal-learn / PM4Py + Anthropic SDK。其余按需引入，避免依赖膨胀。

---

## 3. 建模体量

### 数据规模

| 数据集 | 样本 | 维度 | 计算量级 |
| --- | --- | --- | --- |
| SECOM | 1,567 | 590 | 小样本高维，CPU 分钟级 |
| Bosch | ~1.18M | ~100s 工站特征 | GBM 分钟级，DL 小时级 |
| Tennessee Eastman | 仿真 500+ 小时 | 52 | CPU/GPU 小时级 |
| SWaT / WADI | ~950K | 51 | 单 GPU 足够 |
| BPI Challenge | 10K–100K 事件 | <20 列 | CPU 秒级 |

### 方法体量

- **经典 SPC / 因果发现**：CPU 即可，分钟到小时
- **深度模型**（时序 AE / Transformer）：1–10M 参数，单张 24GB GPU 足够
- **LLM-based**：API 调用为主，单轮全实验约 \$50–\$500 token 成本；本地推理需 7B 起步

### 代码量

- baseline：200–500 行/方法
- 提议方法：1k–3k 行
- 实验脚本 + 评估 + 可视化：约 1k 行

**结论**：整体是**单机可完成**的项目，不需要集群。最重的环节是 LLM 调用成本与深度模型训练时长。

---

## 4. 学术价值上限（诚实分析）

### 价值下限（容易达到）

- 提出对某 baseline 的改进 + 2 个公开数据集上 $+3 \sim +5\%$ F1
- $\to$ **可发表 ESWA / Computers & Industrial Engineering**
- 这是大部分应用类论文的常态，1–2 年内可完成

### 价值中段

- 提出新问题设定（如"多工序联合偏差归因"作为任务）+ 方法有非平凡组合创新（LLM $\times$ 因果 $\times$ 流程的交叉）
- $\to$ **可冲 Technometrics / JQT / IEEE TII**

### 价值上限（难，但可能）

- **定义新研究范式**：把"制造偏差归因"形式化为带 ground-truth 因果图的任务，配套公开 benchmark + 评估协议，被后续工作作为对比基准
- $\to$ **理论与应用双优期刊**：IIE Transactions、Technometrics、IEEE TII；方法新颖性足的话甚至 KDD / AAAI 应用 track
- 引用上限：被同领域 5–10 篇论文作为基准引用（5 年 50–300 次）

### 上限的真实约束

1. **数据局限**：无真实工厂数据 $\to$ 工业落地价值只能"论证"不能"展示"，影响 TII 这类重视落地的期刊
2. **方法新意**：4 个角度都是成熟领域，纯单角度方法创新难；机会在**交叉**（LLM + 因果、流程挖掘 + LLM、SPC + 因果）
3. **理论深度**：交叉应用类期刊不强制理论贡献；冲顶刊需要可证明的性质（如因果可识别性条件、检测势的界）
4. **可复现性反而是优势**：全公开数据集 + 开源代码，被引用门槛低

### 最可能的真实落点

- 一篇 **ESWA 或 TII** 级别论文，5 年引用 30–150 次
- 若踩中 LLM-RCA for manufacturing 这条上升曲线（2025–2027 仍是风口），可能进入引用快车道
- **想冲上限的关键动作**：选一个能**定义任务**的角度（不只是改进方法），并尽量找 1 个可公开的小型真实案例做背书（哪怕脱敏程度很高）

### 不太可能达到的

- NeurIPS / ICML / AAAI 方法主 track：纯方法新意拼不过专门做异常检测 / 因果发现的方法论团队
- OR / Management Science：缺真实工业合作的 case study 价值
- TPAMI：与该领域社区匹配度低

---

## 结论

这是一篇**稳妥的 ESWA / TII 级研究**，天花板是 IIE Transactions 或定义一个被引用的 benchmark。把"任务定义"做扎实比"方法炫技"更可能触达上限。

下一步：在 `02_literature/synthesis.md` 收敛主线后，回看本笔记标注的数学工具，确认哪些会真正进入提议方法。
