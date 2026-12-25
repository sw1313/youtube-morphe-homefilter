# HomeFilter for YouTube Morphe

**简体中文** · [English](README.en.md) · [构建与接入](docs/build.zh-CN.md)

HomeFilter 让你减少在 YouTube 首页重复看到的已订阅频道视频。可以跟随全部订阅，也可以只选几个频道，给它们设置一个共同的过滤概率。去「订阅」页仍然能正常查看视频。

**[下载 HomeFilter 1.4.1 补丁](https://github.com/sw1313/youtube-morphe-homefilter/releases/download/v1.4.1/homefilter-1.4.1.mpp)** · [在 Morphe Manager 中添加补丁源](https://morphe.software/add-source?github=sw1313/youtube-morphe-homefilter) · [发布说明](https://github.com/sw1313/youtube-morphe-homefilter/releases/tag/v1.4.1)

## 在 Morphe Manager 中使用

这是第三方附加补丁，依赖官方 Morphe YouTube 补丁。请在**同一次打补丁**时选中两个来源。无需先安装其他 HomeFilter 版本。

1. 在 Manager 的「设置」中打开「专家模式」。
2. 在「补丁源」点 **＋**，选择以下一种方式添加。
   - **本地**，选择下载的 `homefilter-1.4.1.mpp` 文件。保留原扩展名，无需解压。
   - **远程**，粘贴 `https://github.com/sw1313/youtube-morphe-homefilter`。如果上方的添加链接没有唤起 Manager，请用这种方式。
3. 选择原版 YouTube APK。保留 **Morphe Patches** 标签下的官方推荐项，切换到 **HomeFilter by sw1313** 标签，手动勾选 **HomeFilter**。不同来源有独立的勾选状态。
4. 开始打补丁，完成后按 Manager 的方式安装。若仅选了 HomeFilter，请返回检查两个来源的 YouTube 支持和勾选状态。

验证组合为 YouTube 21.35.448、官方补丁 2.8.0 和 Morphe Desktop 2.8.0。补丁包已通过桌面端完整打包验证，尚未在手机 Manager 内实测导入。此前真机验证的是同一功能的手工集成版。其他 YouTube 版本标为实验性。

发布附件不包含 YouTube APK、官方补丁包或 Magisk 模块。GitHub 的 Source code ZIP 只含源码。[Manager 补丁源使用说明](https://github.com/MorpheApp/morphe-manager/blob/main/docs/patch-sources.md)

## 使用

在已集成补丁的 YouTube 中，打开 **设置 → Morphe → 信息流 → 关键词过滤**，在 **统计** 下点 **首页订阅频道过滤**。

1. 等待「已同步 N 个订阅频道」。点「查看频道」可以核对名单。
2. 开启「屏蔽全部已关注作者」后，名单会跟随订阅和取消订阅自动更新。只想过滤部分频道时，关闭这个开关，点「选择频道」，搜索、勾选后点「确定」。
3. 调整「过滤概率」，点「保存」，下拉刷新首页。

| 概率 | 对选中频道的首页视频卡片有什么影响 |
| --- | --- |
| 0% | 关闭过滤，保留选择 |
| 50% | 对能够识别的视频抽样过滤，单屏比例可能不同 |
| 100% | 隐藏全部匹配的普通视频卡片 |

「全选」在搜索框为空时会恢复自动跟随。有搜索条件时只影响匹配项。过滤不改变你的账号订阅。搜索结果和订阅页不受此规则影响。Shorts 可用 Morphe 自带的「Shorts → 隐藏 Shorts」单独管理。

## 同步和隐私

- 补丁通过 Morphe 的登录上下文读取 YouTube 的 `FEchannels` 频道列表，使用应用本地偏好设置保存名单、选择和概率。无需填写令牌。补丁没有独立的同步服务器。
- 完整同步会更新本地名单。「取消」会丢弃未保存的开关、选择和概率修改。若只读到部分频道，弹窗会提示，点「保存」才会合并到旧名单。
- 也可以导入三列 CSV，依次填写频道 ID、频道网址和频道名称。请勿将个人名单、账号信息或请求日志提交到公开仓库。
- 若显示「暂无名单」，先确认 YouTube 已登录，刷新首页后重新打开设置。看到概率值只能确认配置，名单加载结果以弹窗中的同步状态为准。

## 开发

[构建与接入指南](docs/build.zh-CN.md) 包含独立编译、本地升级、四个 Morphe 接入点和验证方法。界面文字目前为简体中文。

1.4.1 识别 Android 频道列表的直接跳转和嵌套命令两种结构，跳过排序与重新加载指令，避免重复拉取第一页。YouTube 的内部响应可能变化。其他版本和卡片类型需要另行验证。

本项目由社区独立维护。感谢 [Morphe](https://github.com/MorpheApp/morphe-patches) 提供设置与过滤框架。
