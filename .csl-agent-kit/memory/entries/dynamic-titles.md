---
title: 动态标题与视图刷新
summary: 动态标题与视图刷新的适用条件、实现边界及复查要点。
---

- [2026-11-05] Bridge周期发布标题、路径等可变字段时 MUST 用iTerm的async_get_variable读取当前值；动态值非空则 MUST 更新，每个Tab当前Session MUST 以Tab动态标题为最终可见标题，避免用户名或shell fallback覆盖。空值或读取失败 MUST 沿用该Session最近非空缓存，无缓存才退回对象属性；无需Layout变化也 SHOULD 刷新。
- [2026-11-05] ForEach或懒加载行若依赖显式.id强制重建，ID MUST 覆盖相关可变展示字段，Session至少包括名称、焦点、运行状态、退出码，否则 MUST 移除显式ID。正确Store快照不证明界面已重绘；单独改名、不改变焦点或状态时也 MUST 立即更新。
- [2026-11-05] 标题刷新回归 MUST 让初始化缓存与动态标题不同，比较Session动态名称、Tab可见标题与面板；MUST 同步快照和真实窗口画面验证周期更新与读取失败回退，MUST NOT 依赖重启或无关状态变化。
