# 以原生组件优化 shadcn 风格界面

| Field | Value |
| --- | --- |
| Status | Completed (2026-12-04 11:49) |
| Artifacts | [Artifacts](../artifacts/native-shadcn-ui/) |
| Kind | Task |

## Plan

1. 保存现有全部改动的 Git 检查点。
2. 以原生 SwiftUI 实现中性表面、细边框、圆角及选中状态。
3. 构建并观察本次产物，核对改动与交互边界。

## Task Summary

**原生界面**：[iTermate](../../iTermate/) 增加语义色与圆角样式，统一菜单栏卡片、筛选控件和按钮；浮动会话面板增加分隔、选中描边与底栏。设置页使用原生 List 侧栏，保留七类设置与既有状态服务。

## Execution Log

### 001 — 保存本地改动并完成首轮构建

已在界面修改前将全部本地改动提交为 `5be300a`，包含原有 README、图片、记忆与任务记录。以 shadcn/ui 官方 theming 文档的语义 token 与圆角尺度为参考，修改原生浮动面板和菜单栏视图。macOS 最低版本为 13.0，继续使用既有 scene 和 store。首轮 Debug 构建成功，只有原有 Keychain API 弃用警告；后续统计卡片布局微调仍需重新构建。`agent-desktop` 未安装，可用 `cua-driver` 已完成状态检查，尚未观察本次产物。未运行测试。

### 002 — 原生侧栏与运行截图

设置页以原生 List 和局部选择状态替换 TabView，保留全部七个内容入口与原有依赖。最终 Debug 构建成功。关闭原运行实例并启动 `/tmp/itermate-native-ui-build/Build/Products/Debug/iTermate.app`，未安装至 Applications。已取得并查看 [深色面板截图](../artifacts/native-shadcn-ui/evidence/panel-dark.png)，布局与选中描边正常。cua-driver 无法解析该浮动窗口的 AXWindow，也无法使其获得前台焦点；未送达点击。设置与菜单栏交互、浅色模式尚未运行实测。源码检查显示设置分类全部保留、原有业务动作与状态图标实现未修改。未运行单元测试。

## Self Assessment

| Dimension | Grade | Basis and evidence | Limitations |
| --- | --- | --- | --- |
| 简洁性 | S | 复用 SwiftUI List、Button、Form 和现有服务，无新增依赖。 | 未知重大缺口无。 |
| 稳定性 | A | macOS 13 兼容 API；Debug 构建成功；差异检查确认业务动作未改，截图确认面板布局。 | 设置侧栏及菜单栏尚未点击实测，浅色模式未观察。 |
| 完整性 | A | 修改前提交全部本地改动，原生界面样式已接入三个入口；有构建与实际面板截图。 | 不宣称全部交互或浅色视觉已验收。 |

## Target
- [x] T1: 修改界面前已将现有全部本地改动提交至 Git
- [x] T2: iTermate 界面采用 shadcn/ui 风格且所有组件使用原生实现
- [x] T3: 完成可用的构建与界面验证并保留既有功能

## Result

- T1: 界面修改前 git add -A 并提交 5be300a；全部原本 tracked/untracked 本地改动纳入该提交。
- T2: 三个原生视图入口采用语义色、6/10/14pt 圆角、描边卡片及 List 侧栏；无 WebView、React 或新增依赖。范围见 evidence/ui.diff。
- T3: 最终 arm64 Debug build 成功，git diff --check 通过；本次产物深色面板截图已观察，原业务动作与七类设置入口静态保留。菜单栏/设置点击及浅色视觉未实测，未运行测试。
- Review gate: Passed — 独立只读 Reviewer e974a4e2 无 findings，无 Target 阻断风险；主 Agent check-evidence 验证冻结文件快照通过，diff --check 通过。
## Review Assessment

- Schema: task-review-assessment/v1
- Level: R2
- State: Current
- Reason: 设置导航结构变化，涉及多个界面入口且 GUI 交互验证有限，需独立检查遗漏。
- Snapshot: snapshot:tasks/artifacts/native-shadcn-ui/evidence/19ce2cae1888f64c472d50d840befb7e20c5317f20ac0d64672b6755d3ffedde.json#19ce2cae1888f64c472d50d840befb7e20c5317f20ac0d64672b6755d3ffedde
- Evidence: Result T1-T3 与 Execution Log 002，实际产物截图、最终 Debug 构建与源码差异检查。
- Task fingerprint: c56d00fea6a4ef4aaa1f0027ba84008cef74d8e94e49357fe796940c0addc033

## Review Reports

- Schema: task-review-reports/v1

| Round | Report | Snapshot | Outcome | SHA256 |
| --- | --- | --- | --- | --- |
| 01 | [Round 01](../artifacts/native-shadcn-ui/reviews/round-01.md) | snapshot:tasks/artifacts/native-shadcn-ui/evidence/19ce2cae1888f64c472d50d840befb7e20c5317f20ac0d64672b6755d3ffedde.json#19ce2cae1888f64c472d50d840befb7e20c5317f20ac0d64672b6755d3ffedde | no blocking findings | 66fcee7d97ad97e08ad48f1fa65fd9015ce178ab9432fef87dde9050ca88dbe2 |

## Verification

- Passed: 审查后 check-evidence 验证源码/截图/diff 快照及 round-01 报告一致，git diff --check 通过；最终 Debug 构建已通过且源码无变化。深色面板已观察；设置和菜单栏点击、浅色未实测，未运行测试。
