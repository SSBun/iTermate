# 修复回退后 Bridge 连接失败

| Field | Value |
| --- | --- |
| Status | Completed (2026-12-07 14:27) |
| Kind | Task |

## Plan

1. 检查当前运行应用、Bridge 进程和 Unix socket。
2. 针对已确认故障恢复 Bridge，验证握手及会话快照。

## Task Summary

未修改产品源码；仅终止失效的旧 Bridge 进程并通过现有 it2run 入口重启服务。

## Self Assessment

| Dimension | Grade | Basis and evidence | Limitations |
| --- | --- | --- | --- |
| 简洁性 | S | 仅恢复失效 Bridge 服务，未引入源码改动。 | 无已知多余操作。 |
| 稳定性 | A | hello/snapshot 实测通过，lsof 确认应用与新 Bridge 的 Unix peer 对应。 | 旧 Bridge 失联的最初诱因未确认，未证明长期不复发。 |
| 完整性 | S | 已恢复 socket、实时会话读取及当前应用连接。 | 未进行 GUI 截图复验，未运行测试。 |

## Execution Log

### 001 — 发现旧 Bridge 持锁但无服务端口

截图错误对应当前 DerivedData 应用 PID 20445。日志中 Unix socket 连接失败为 ENOENT，实际 bridge.sock 不存在。旧 Python Bridge PID 41705 自 12 月 4 日运行至今，仍打开 bridge.lock，但 lsof 仅显示内部 socketpair，无 Bridge Unix listener 或 iTerm2 TCP 连接。直接通过 it2run 启动后仍未出现 socket。源码在主入口先获取排他锁，随后通过 iterm2.run_forever 进入 main，成功后才创建 Bridge listener；旧进程持锁会排除新的启动。下一步仅结束旧 Bridge 并通过原生 it2run 重新启动，不重启 iTerm2、不修改权限。

### 002 — 恢复并验证实时连接

终止旧 PID 41705 后，应用的既有重连与 it2run 启动重新建立 Bridge PID 34066。手动启动与应用自动启动短时重叠，排他锁保留一个 Bridge 实例。socket 已重新创建，权限 0600；只读 Python Unix socket 探针收到 hello 和 snapshot，含 1 window、2 tabs、3 sessions。lsof 显示应用 PID 20445 fd7 的 peer 为 `0xbe24c630a692d455`，该端点对应 Bridge PID 34066 fd9，证明当前应用已连接。未修改源码、配置或权限，未重启 iTerm2。原先 Bridge 为何失去 API 连接尚未确定，不能归因于 SwiftUI 回退；本次只确认并恢复旧进程持锁且 socket 缺失造成的阻断。未运行测试。

## Target
- [x] T1: 定位当前运行应用无法连接 iTerm2 Bridge 的实际原因
- [x] T2: 以最小必要修复恢复 Bridge 连接并验证实时会话可读取

## Result

- T1: 当前应用日志 ENOENT，bridge.sock 缺失；旧进程 41705 持有 bridge.lock 且没有 listener，阻止新 Bridge 启动；旧进程失去 API 连接的最初原因未知。
- T2: 重启 Bridge 后 hello/snapshot 成功，读取 1 窗口、2 标签、3 会话；lsof 双向 peer 确认应用 20445 连接新 Bridge 34066。
- Review gate: Skipped — See Review Assessment for the recorded exemption
## Review Assessment

- Schema: task-review-assessment/v1
- Level: R0
- State: Current
- Reason: 只恢复运行服务，无产品文件改动，结果由实际 socket 握手及 peer 对应验证。
- Snapshot: runtime:app-20445-bridge-34066-unix-peer-be24c630a692d455
- Evidence: Execution Log 001/002 的进程、socket 和实时快照观察。
- Task fingerprint: eb191fe533f1ebbd4169a67a03d7396082e62572d7985d77e22c9a37114e47c9

## Verification

- Passed: 重启后实时 hello/snapshot 成功，lsof 应用 fd7 对应 Bridge fd9，单一 Bridge 进程保留；git diff --check 通过。未运行测试，未证明长期不复发。
