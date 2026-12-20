# k-event-timerwheel

K1088 · 分层时间轮 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

分层时间轮定时器引擎，按节拍推进当前时钟并触发所有到期且未撤销的定时项，禁止倒退节拍。

## 架构与安装

根门面 [`event_timerwheel.k`](event_timerwheel.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import event_timerwheel;`：

```sh
k add kense-labs/k-event-timerwheel --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](event_timerwheel.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：推进步长 -1..5 与 3 个定时器截止节拍/撤销态共 48 组时间轮推进校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
