# k-perf-pprof

K1184 · 分析样本读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

pprof 性能分析样本读取器，校验采样周期与最小有效样本数（>=3），汇总总耗时与最大异常慢样本。

## 架构与安装

根门面 [`perf_pprof.k`](perf_pprof.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import perf_pprof;`：

```sh
k add kense-labs/k-perf-pprof --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](perf_pprof.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：采样周期、样本数与含显著慢样本序列共 32 组 pprof 读取校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
