# k-ffi-opaque

K1030 · 不透明类型注册 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

不透明外部类型注册表，维护唯一类型标签与析构回调绑定，拒绝重复标签或空析构注册。

## 架构与安装

根门面 [`ffi_opaque.k`](ffi_opaque.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ffi_opaque;`：

```sh
k add kense-labs/k-ffi-opaque --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ffi_opaque.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容量 4、已有类型标签与待注册标签/析构 ID 组合共 40 组类型注册校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
