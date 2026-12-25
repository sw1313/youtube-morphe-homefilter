# 构建和接入 HomeFilter 1.4.1

[返回首页](../README.md) · [English](build.en.md)

## 独立构建

准备 JDK 17、Gradle、Python 3.11、Android SDK Platform 35 和 Build Tools 36.0.0。将 `ANDROID_HOME` 指向 SDK 根目录，确保 `java`、`javac`、`gradle` 和 `python` 在 PATH 中。已用 Gradle 9.4.1 验证。若使用其他已安装的 Build Tools，可用环境变量 `BUILD_TOOLS` 指定版本。

在仓库根目录执行以下命令。

```sh
gradle deps
python build.py
```

第一条命令从 Maven Central 获取构建工具和测试依赖。第二条运行 8 项离线测试，生成 `build/patch/homefilter.dex` 和 `build/patch/smali/`。无需连接手机，单独的 DEX 不能直接刷入。编译时使用的 `stubs/` 只有接口声明，不会打包到补丁中。

| 路径 | 内容 |
| --- | --- |
| `src/HomeDialog.java` | 弹窗、进度、概率、频道搜索和多选 |
| `src/HomeSync.java` | 订阅请求、频道识别和分页 |
| `src/SyncResult.java` | 空名单判断和同步写入 |
| `smali/` | 已有自制补丁的设置、卡片判断、概率抽样、CSV 和事件处理代码 |
| `tests/ParserTest.java` | 合成数据测试，包括空结果、分页、嵌套命令和部分响应 |

## 构建 Manager 补丁包

先按上文运行 `python build.py`，再将 Java 切换到 JDK 21，指定 Gradle 9.4.1 的安装目录 `GRADLE_HOME`。下载 [Morphe Desktop 2.8.0](https://github.com/MorpheApp/morphe-desktop/releases/tag/v2.8.0)的完整 JAR，替换下面命令中的示例路径。

```sh
python manager/bundle.py /path/to/morphe-desktop-2.8.0-all.jar
```

输出在 `build/manager/homefilter-1.4.1.mpp`。脚本从本地 Desktop JAR 提取编译所需的 API，用 Gradle 附带的 Kotlin 编译器构建入口，用 D8 生成 Android 补丁代码，最后调用 Desktop 列出可用补丁。发布包同时包含桌面入口、Android 入口和自制扩展。`build/manager/patches-bundle.json` 是此仓库发布时使用的远程源元数据。自行发布时请先修改仓库地址、作者和版本信息。

Manager 版本通过 `manager/HomeFilterPatch.kt` 接入四个宿主方法。它等待其他补丁加载扩展后再写入，缺少所需接口时会中止。下文是手工集成和旧版模块的替代路径，不需要和 Manager 叠加使用。

## 升级已有模块

已有同系列 HomeFilter 1.3、1.3.1 或 1.4 模块时，先保留原文件，完成上面的构建，再运行以下命令。输入和输出文件名可自行替换。

```sh
python tools/upgrade.py old-module.zip build/HomeFilter-1.4.1.zip
```

仅适用于已有四个接入点、且 `base.apk` 最后一个条目为补丁独占的 `classes17.dex` 的模块。脚本检查布局和补丁类，更新模块版本及补丁 DEX，核对 APK 条目偏移和 ZIP 完整性。它沿用你提供的模块安装脚本。原始 Magisk 模块框架来自 kmdtaufik 的发布版本，未包含在仓库中。

在已验证的模块布局下，用 Magisk 安装本地生成的完整 ZIP。挂载成功后重新打开 YouTube 即可。若安装日志出现 `Mount failed`，先排查挂载结果。请勿单独安装挂载用的 `base.apk`。

## 首次接入兼容的 Morphe 构建

这条路径面向有现成 Android 打包流程的开发者。用自己的 Morphe 构建生成 baksmali 目录，每个输入根目录应直接包含 `app/`。以下示例使用验证版本的两个目录。

```sh
python tools/hooks.py smali_classes14 smali_classes15
```

脚本只向 `build/overlay/` 写入四个文件。核对差异后，把各文件合并回它原来所在的 DEX 源目录。再将 `build/patch/homefilter.dex` 作为下一个空闲的连续 DEX 加入应用，或合并补丁 smali，两种方式任选其一。宿主需提供 Morphe 的对话框、登录状态、请求和视频卡片解析接口。检查方法签名、访问权限和寄存器布局，再用自己的流程组装、对齐和部署。脚本没有验证任意 Morphe 版本的二进制兼容性。

| 宿主方法 | 补丁调用 |
| --- | --- |
| `KeywordContentStatsPreferenceCategory.buildRows` | `HomeControl.attach` 添加入口 |
| `KeywordContentFilter.onElementLoaded` | `HomeControl.observeChannel` 识别频道 |
| `AuthUtils.setRequestHeaders` | `HomeControl.subscriptionEvent` 仅接收请求路径参数，识别订阅变化 |
| `BufferPhraseFilter.isFiltered` | `HomeControl.card` 匹配首页视频并决定是否过滤 |

## 真机检查

先确认频道同步成功，打开名单核对名称。设为 100% 后刷新首页，核对选中频道的普通视频是否隐藏，再检查搜索与订阅页。设为 0% 可关闭过滤。每次刷新可能产生不同的推荐，拦截计数按进程统计，无法直接推算减少了多少条不重复的视频。

1.4.1 已在前述版本组合上验证名单加载和全选状态。仓库的离线测试使用合成数据，无法代替真实账号或设备测试。反馈问题时请提供版本、复现步骤和脱敏的状态提示。
