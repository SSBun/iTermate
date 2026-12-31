# 修复 mise Node 切换后 venom-cli 命令不可用

| Field | Value |
| --- | --- |
| Status | Completed (2026-12-07 11:18) |
| Kind | Task |

## Target
- [x] T1: 当前 zsh 可找到并运行 venom-cli，入口不绑定单个 mise Node 安装目录
- [x] T2: 保留现有 CLI 行为，以最小变更修复且不执行项目构建

## Execution Log

### 001 — 修复独立命令入口

源码入口已使用 env node，无需修改源码。新增 ~/.local/bin/venom-cli 符号链接指向 /Users/caishilin/Desktop/work/apps/venom-cli/node-bin/venom-cli.js；此前该路径不存在，未覆盖文件。登录 zsh 命令解析、版本与帮助通过；mise exec 在 Node 22.22.2 和 22.22.3 下均输出 2.4.1。未执行构建或测试。

## Task Summary

**本机命令入口**：新增 ~/.local/bin/venom-cli 符号链接，复用本地 CLI 及 env node 入口，没有修改项目源码。

## Self Assessment

| Dimension | Grade | Basis and evidence | Limitations |
| --- | --- | --- | --- |
| 简洁性 | S | 仅新增一个链接，无新增代码依赖 | 依赖本地源码目录保留 |
| 稳定性 | A | 登录 zsh 解析版本帮助及两个 Node 版本下运行通过 | 未运行构建测试，其他 Node 需满足 engines |
| 完整性 | S | 命令恢复且入口不绑定单个 Node 目录 | 未扩展依赖管理 |

## Result

- T1: 登录 zsh 解析到 ~/.local/bin/venom-cli；版本为 2.4.1；mise exec node@22.22.2 与 node@22.22.3 均运行成功
- T2: 仅新增符号链接，源码未修改；帮助输出正常，未运行构建测试
- Review gate: Skipped — See Review Assessment for the recorded exemption
## Review Assessment

- Schema: task-review-assessment/v1
- Level: R1
- State: Current
- Reason: 单个可移除的本地命令链接修复
- Snapshot: 外部符号链接 /Users/caishilin/.local/bin/venom-cli -> /Users/caishilin/Desktop/work/apps/venom-cli/node-bin/venom-cli.js
- Evidence: 登录 zsh 版本帮助输出及两个 mise Node 版本执行均通过
- Result clarity: 恢复已明确报错的命令入口
- Bounded impact: 仅新增此前不存在的用户 bin 链接
- Low risk: 未覆盖文件，移除链接即可恢复原状
- Sufficient verification: 命令解析版本帮助及两个 Node 环境的版本运行通过
- Task fingerprint: e243b45903877f25e6a644f3cbb76191b114501c1f87ce8dd2a98c2a3dbe9e58

## Verification

- Passed: 再次核对 ls -l 链接目标正确，两个 mise Node 版本输出 2.4.1；未运行测试或构建
