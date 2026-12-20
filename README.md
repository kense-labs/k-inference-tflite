# k-inference-tflite

K1730 · 轻量端侧执行 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

端侧轻量 INT8 量化推理内核，执行整型乘加右移并饱和截断至 [-128, 127]，严格校验输入区间与移位量。

## 架构与安装

根门面 [`inference_tflite.k`](inference_tflite.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import inference_tflite;`：

```sh
k add kense-labs/k-inference-tflite --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](inference_tflite.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：移位参数、输入范围（INT8）与饱和边界共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
