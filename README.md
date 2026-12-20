# k-ecosystem-checksums

K1991 · 发布文件摘要核对 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

发布产物文件摘要核对器，逐文件比对预期摘要与实际摘要，发现任一摘要失配或零摘要立即阻断并报告失配数。

## 架构与安装

根门面 [`ecosystem_checksums.k`](ecosystem_checksums.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_checksums;`：

```sh
k add kense-labs/k-ecosystem-checksums --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_checksums.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：全匹配、单文件篡改与空摘要清单共 16 组发布摘要核对验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
