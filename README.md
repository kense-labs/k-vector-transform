# k-vector-transform

K1451 · 二维仿射变换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 二维仿射矩阵(3x2 定点千分比)点变换器，计算行列式并按要求拒绝奇异不可逆退化矩阵。

## 架构与安装

根门面 [`vector_transform.k`](vector_transform.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vector_transform;`：

```sh
k add kense-labs/k-vector-transform --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vector_transform.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：矩阵行列式(奇异/非奇异)、可逆约束标志与平移输入共 24 组仿射变换验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
