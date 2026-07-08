# tests — 单元测试

## 命名
`test_<module>.py`，与 `src/<module>.py` 对应。

## 运行
```bash
make test
# 或
pytest tests/ -q
```

## 约定
- 数据加载测试用 `tests/fixtures/` 下的小样例
- 不依赖 `03_datasets/_external/` 的真实数据
