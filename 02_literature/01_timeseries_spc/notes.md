# 01 时序异常 / SPC — 调研笔记

## 子领域
- 经典 SPC：Shewhart、CUSUM、EWMA、Hotelling T²
- 深度 SPC：Deep learning for control charts
- 多变量异常检测：Isolation Forest, LOF, Autoencoder, GAN-based
- 时序异常：Prophet, ARIMA residual, LSTM-AE, TranAD, TimesNet

## 关键文献
见 `key_papers.md`。

## 与本项目对齐
- 工艺环节多变量时序监控 → A 模态
- 检测"偏差发生"是入口能力
- 局限：检测 ≠ 归因，需配合因果或 LLM 角度

## 候选数据集
SECOM, Tennessee Eastman, SWaT, MSL/SMAP
