# k-binaryfmt-pdb

K1166 · 程序数据库读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

程序数据库（PDB/MSF）符号流加载器，校验 MSF 块大小（1024/2048/4096）与流目录不越过总块数。

## 架构与安装

根门面 [`binaryfmt_pdb.k`](binaryfmt_pdb.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_pdb;`：

```sh
k add kense-labs/k-binaryfmt-pdb --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_pdb.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：块大小、总块数与符号流起始块/字节数共 36 组 PDB 符号流加载验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
