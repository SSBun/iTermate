# 安装 e2e macOS 客户端测试工具

| Field | Value |
| --- | --- |
| Status | Completed (2026-12-04 10:23) |
| Kind | Task |

## Target
- [x] T1: 在本机安装 e2e CLI 和原生 macOS 测试所需引擎，并确认命令可运行
- [x] T2: 验证桌面驱动的可用性，提供测试入口及必要权限说明

## Execution Log

### 001 — 安装和环境检查

独立安装 Node 22.22.3（未改变激活配置），在用户目录安装精确版本 e2e 0.26.1、desktop 0.1.1 及 arm64 驱动。建立 PATH 中的 e2e 启动脚本并禁用遥测。首次错误地假定引擎与 CLI 同版本，npm 返回 ETARGET，随后查询并安装引擎实际发布版本 0.1.1。doctor 最终确认配置、驱动、辅助功能和屏幕录制权限均通过。没有启动应用、调用模型或运行测试。

## Task Summary

**本机 e2e 环境**：在 [安装目录](/Users/caishilin/.local/share/e2e-macos) 安装 CLI 与桌面引擎，加入示例配置和中文说明；在 [启动脚本](/Users/caishilin/.local/bin/e2e) 固定独立 Node 运行时并关闭遥测。没有修改 iTermate 产品代码。

## Self Assessment

| Dimension | Grade | Basis and evidence | Limitations |
| --- | --- | --- | --- |
| 简洁性 | S | 使用官方 npm 包和独立运行目录，保留现有 Node 配置 | 无已知实质缺口 |
| 稳定性 | A | CLI 版本、启动脚本语法、原生驱动与两项权限经 doctor 检查通过 | 未执行 GUI 测试，不能证明具体客户端兼容性 |
| 完整性 | A | 命令可直接调用，示例配置和使用说明已提供 | 自然语言步骤尚未配置模型；不影响定位器测试 |

## Result

- T1: e2e --version 为 0.26.1；npm ls 确认 desktop 0.1.1 与 darwin-arm64 0.1.1；使用独立 Node 22.22.3。
- T2: doctor 确认驱动、辅助功能、屏幕录制均通过；示例配置与中文使用说明已写入安装目录。未运行 GUI 测试。
- Review gate: Skipped — See Review Assessment for the recorded exemption
## Review Assessment

- Schema: task-review-assessment/v1
- Level: R1
- State: Current
- Reason: 官方工具的隔离本机安装，未改变产品代码或全局运行时配置
- Snapshot: external-install:e2e-0.26.1-desktop-0.1.1;launcher-sha256:33d2b86f11c4121fc28b9cf78c588189204ab2186ac277164636c6a0ca2b6891;lock-sha256:8f7993657d83821fa13b8c45c7c76d3643e996239be05520b36d91d9470361b2;config-sha256:da52950713bd5499c8999b8787be5546594a0e07d77a6b7b5b64e2032e81e59f;guide-sha256:1e7591005efe1e41fbc12b5e05ca557ba82a8c744fdf9bcbfa730597c1aca2e6
- Evidence: 版本输出、npm ls、sh -n、两次最终配置 doctor 检查均通过
- Result clarity: 要求安装原生 macOS 客户端测试工具，CLI 与引擎就绪
- Bounded impact: 仅独立安装目录和用户 PATH 中的启动脚本
- Low risk: 安装可移除，未操作客户端数据，未改变系统隐私权限
- Sufficient verification: doctor 实测驱动加载及权限；未运行单元测试或 GUI 测试
- Task fingerprint: f62c48977d4dea3c8f217a617826b5fc83e32f7395d024ff50bcf7fa25491c97

## Verification

- Passed: 重新运行 doctor 全部环境检查通过，sh -n 通过，外部交付文件 SHA256 已核对；模型未配置但定位器测试可用
