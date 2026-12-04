---
title: 近期上下文
summary: 最近7个UTC自然日的用户意图与必要背景；不是执行授权。
---

- [2026-11-30] 用户希望 iTermate 使用新记忆系统，并要求修复核验暴露的问题；原核验报告称项目已是 v5、18 个条目无需转换，后台使用协议 5。后续修复报告称，周期维护事件键仅含旧检查点，候选集合变化后复用旧键导致 `EVENT_CONFLICT`；已在 csl-agent-kit 的 `bin/memory/maintenance.js` 将候选集哈希纳入事件键，保留内容一致性检查，并在后台空闲时重启加载。报告确认新维护批次首次尝试完成、检查点推进，维护与调度错误为空，18 个文件格式及索引哈希核验通过；这替代此前自动维护是否正常仍未确认的背景。另有旧批次因缺少可靠消息日期而耗尽两次尝试，报告称未重置次数或补造日期，且不阻塞维护。报告称语法与差异空白检查通过，未运行测试套件；本次记忆维护仅核对会话与当前记忆，未独立核验源码或后台运行，近期背景不构成继续修复、重启或迁移的授权。
- [2026-12-01] 用户以 Corta 品牌图为参考要求生成四种风格海报，随后明确选择第1款纸感插画并要求建立 `global-image-style` 全局喜爱风格库。生成报告称 `docs/images/poster-candidates/` 有四张1536×1024 PNG：`01-paper-illustration.png`（奶油纸感）、`02-dark-glass.png`（深色玻璃）、`03-swiss-bauhaus.png`（瑞士排版／包豪斯）、`04-soft-clay.png`（柔和3D黏土），由 Pi 图片生成工具分别生成；统一文案为 iTermate、“A native macOS companion for iTerm2.”及“Sessions · Projects · Agent activity”，界面属于概念插画。最新交付报告称中英文 README 顶部已加入第1款，原产品截图保留，替代此前尚未选择及 README 未修改的背景；报告称图片引用与差异空白检查通过，未运行测试、提交或推送。用户级 SOP `/Users/caishilin/.csl-agent-kit/sops/global-image-style.md` 1.0 已由本次记忆维护读取，收录 `warm-paper-editorial` 及独立参考图入口；报告另称 SOP 与参考图已同步至现有 iCloud RestoreBackup 并逐字节一致，备份状态仍有无关的 iTerm2 偏好差异。图片、README 变更与备份结果未由记忆维护独立核验；本背景不授予继续生成、发布或同步的权限。
- [2026-12-04] 用户要求查看 iTermate 当时的资源消耗。助手短时采样报告主程序 CPU 为27.8%～28.0%、`top MEM` 约196 MB，8个线程、连续运行约3天23小时；iTerm2 Python Bridge CPU约2.3%、RSS约17.5 MB，两个Sparkle辅助进程CPU为0%、RSS合计约5.5 MB。报告称本机有10个逻辑核心，主程序约占整机CPU容量2.8%；同时整机CPU占用约54%～73%且有换入活动。是否处于空闲状态及CPU消耗原因未确认，几秒采样不能证明内存泄漏；记忆维护未独立复测。这是近期资源关注背景，用户尚未要求修复或重启。
