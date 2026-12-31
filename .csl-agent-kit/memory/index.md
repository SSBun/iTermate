---
schema: csl-memory-index/v4
formatVersion: 5
scope: project
generation: c0dcea8b3403965432ba4ce5af4aee986dfae959418c1f131fbec09b755f0bcf
count: 18
entries: entries
---

# 项目记忆索引

索引只描述当前知识。先定位主题，再读取正文及适用条件；覆盖不足时搜索全部当前正文。写入前重新读取文件hash；索引过期时以entries中的实际文件为准。

## [Agent生命周期](entries/agent-lifecycle.md)

Agent生命周期的适用条件、实现边界及复查要点。

sha256: 468f97e9860381e6cee763baf98920d058e3443f19c49ed2cc549e2ddb4a254e

## [Bridge协议与集成兼容](entries/bridge-protocol.md)

App自管Bridge的内部协议边界、独立更新集成的格式兼容，以及变更后的验收要求。

sha256: 95d647a08df03fd5c6362e58e80ec080687a6c76ac7f699f839473adab94daf9

## [Bridge重连与状态恢复](entries/bridge-recovery.md)

Bridge重连、单实例锁与 socket 故障诊断，以及会话状态恢复的实现边界和复查要点。

sha256: e2620582b03e3e464cedbb7c2ae2c8e8d7b6d88a05d37ab89e7ab7115af0dd51

## [配置与用户意图](entries/configuration.md)

共享配置的并发写入保护、持久化用户意图与外部能力的分离，以及历史配置迁移边界。

sha256: c2d7039a9f71984cab5e949e1a9999a8dcd71be8b2cf051fcb769567d568ce05

## [项目基础信息](entries/context.md)

项目基础信息的适用条件、实现边界及复查要点。

sha256: 7fcb50f0ea793e74e37eaf799a49a66b2394b54afc0066bd43d347e07ac20f3b

## [动态标题与视图刷新](entries/dynamic-titles.md)

动态标题与视图刷新的适用条件、实现边界及复查要点。

sha256: fe885c5537840bfd0a149c48b63cd906fd44ef1ed4f10d0024e5d7964a280aa1

## [通用经验](entries/lessons.md)

项目内源码交付、安装与运行边界、公开发布与 Sparkle 核验、回复分类回归、Decision 固定集实测及 macOS 界面和通知验证经验。

sha256: e1b9f5b3c8e2c3c4f31ba6affc57b95685023ec0ad13d16a8a566954cc739b4b

## [AI模型、问题判断与标题](entries/local-model.md)

LLM与Decision提供商、模型目录与思考等级、标题和问题判断路由，以及Keychain凭据与App代理边界。

sha256: facd3906f67d009f39937a7788744aa9771e0368e3762016b5848424028626e4

## [面板悬停与命中](entries/panel-hover.md)

浮动会话面板的悬停追踪、命中行为、控件提示及桌面验证边界。

sha256: 2e845d38af0f86671d7e13dc9bc6995543bac4f175166d7dbbe46064ab97c128

## [面板前台可见性](entries/panel-visibility.md)

浮动面板跟随目标应用前台状态的条件及可见性验收。

sha256: bf236ad75d0e3aeffc303c9ab882323f24f99aaa07244f4ecefd0e5ee6779bed

## [Pi标题、归档与恢复](entries/pi-archives.md)

Pi标题、归档与恢复的适用条件、实现边界及复查要点。

sha256: bd5a821376397cf74287bc7ca6b442025a142f71cbf0f57f56c38f935252ae99

## [Pi状态恢复](entries/pi-status.md)

Pi状态恢复的适用条件、实现边界及复查要点。

sha256: 288daed6bf000006c201784cceb56a0483a806ace77889f2300304e62b2df883

## [列表分组与焦点](entries/session-grouping.md)

跨 Window/Tab 全局焦点唯一性、分组信息层级、项目标题栏操作及回归检查。

sha256: b87e1ed291b7dd605ed75c0b5be88e32cf8c5ca7ca8350f147bb6c7aab5de091

## [数据源与会话导航](entries/session-navigation.md)

iTerm2 数据源、会话导航与 Pi 状态边界，以及 Rex 后台标题的独立启用和标签页定位。

sha256: 294bf19326c5bd68d33bc204007f7ae3338af424a53b2e223a0e4bc30eaa157e

## [会话列表与状态展示](entries/session-ui.md)

会话列表与状态展示的适用条件、实现边界及复查要点。

sha256: fba1786426620d8b74a4677693562b8a2b455c0068ed2a48418a93bb2351cdce

## [工程与系统集成](entries/system-integration.md)

工程与系统集成的适用条件、实现边界及复查要点。

sha256: c2d308707a9a52aca7fb2cdf3ca67ce11edd4567abe48dd04f2d9160f257615b

## [近期上下文](entries/temp.md)

最近7个UTC自然日的用户意图与必要背景；不是执行授权。

sha256: 055c81fb3596cbdfcccac826de41509dddfeda37bcbde7ba44e4549aa3d676ed

## [视觉设计与资源验收](entries/visual-design.md)

具象参考与图像生成确认边界、菜单栏资源尺寸、原生 macOS 界面及视觉验收经验。

sha256: 5f04c8924b06fd2f08f595c24fb74d061985977ed9aa475192853df5e414ab1a
