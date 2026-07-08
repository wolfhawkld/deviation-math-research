# 候选数据集清单

> 每个数据集一节，按上面表格的顺序。完成后在 `selection.md` 给出最终选型。

## SECOM
- 来源：UCI ML Repository
- URL：https://archive.ics.uci.edu/dataset/179/secom
- 规模：1567 样本 × 590 特征 + 标签
- 模态：多变量表格
- 缺失：大量
- 许可：UCI 默认
- 对齐工艺环节：半导体晶圆制造（多工序汇总）
- 已知问题：高维、缺失、类别不平衡
- 备注：经典 SPC 基准，但工序级信息已聚合

## Bosch Production Line
- 来源：Kaggle (Bosch Production Line Performance)
- 规模：~118 万件，分类+数值特征
- 模态：多工站表格
- 对齐工艺环节：多工站串联，含工站编号
- 备注：可构造工序因果图假设

## Tennessee Eastman
- 来源：开源仿真（多个版本，如 Reinartz/Braner 实现）
- 规模：52 变量时序，21 类故障
- 模态：多变量时序
- 对齐工艺环节：连续化工过程
- 备注：工艺结构已知，适合因果验证

## PHM
- 来源：PHM Society 各年挑战赛
- 备注：多年度多任务，按需选子集

## SWaT / WADI
- 来源：新加坡科技设计大学 (iTrust)
- 模态：多变量时序，含攻击标签
- 对齐：水处理工控，多工站

## BPI Challenge
- 来源：https://data.4tu.nl/collection/BPI_Challenge
- 模态：事件日志
- 对齐：流程合规/偏差

## CWRU Bearing
- 来源：Case Western Reserve University
- 模态：振动信号
- 备注：信号类，备选

## HAI
- 来源：HIL-based Augmented ICS
- 模态：工控时序
- 备注：安全类，备选
