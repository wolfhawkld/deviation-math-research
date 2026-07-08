# src — 共用库代码

## 子模块
- `data/` — 数据加载与预处理（每个数据集一个 loader）
- `features/` — 特征工程
- `models/` — 方法实现（baseline + proposed）
- `eval/` — 评估指标与运行归档
- `viz/` — 可视化
- `utils/` — 通用工具

## 约定
- 每个模块有 `__init__.py`
- 公开函数通过 `__init__.py` 导出
- 用 type hints + docstring
- 命名：snake_case 文件，PascalCase 类
