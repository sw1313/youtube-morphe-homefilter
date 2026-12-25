# HomeFilter for YouTube Morphe

[简体中文](README.md) · **English** · [Build and integration](docs/build.en.md)

HomeFilter reduces repeat recommendations from channels you already follow. Choose all subscriptions or select individual channels, then set a shared per-video filtering probability. You can still watch those channels in the Subscriptions feed.

**[Download HomeFilter 1.4.1](https://github.com/sw1313/youtube-morphe-homefilter/releases/download/v1.4.1/homefilter-1.4.1.mpp)** · [Add source in Morphe Manager](https://morphe.software/add-source?github=sw1313/youtube-morphe-homefilter) · [Release notes](https://github.com/sw1313/youtube-morphe-homefilter/releases/tag/v1.4.1)

## Use in Morphe Manager

This third-party add-on depends on the official Morphe YouTube patches. Select both sources in **one patching run**. No previous HomeFilter installation is required.

1. Enable **Expert mode** in Manager settings.
2. Open **Sources → +** and choose one import method.
   - **Local** — select `homefilter-1.4.1.mpp` as downloaded. Keep its extension and leave it zipped.
   - **Remote** — paste `https://github.com/sw1313/youtube-morphe-homefilter`. Use this if the add-source link above does not open Manager.
3. Choose an original YouTube APK. Keep the recommended selection on the **Morphe Patches** tab. Switch to **HomeFilter by sw1313** and manually select **HomeFilter**. Each source has its own selection.
4. Patch and install through Manager. If HomeFilter reports a missing dependency, confirm both sources are enabled for YouTube and both tabs have patches selected.

Tested with YouTube 21.35.448, official patches 2.8.0 and Morphe Desktop 2.8.0. Full desktop patching passed. Import in the Android Manager app has not been tested. Earlier device tests used the manually integrated build. Other YouTube versions are experimental.

The release excludes YouTube APKs, official bundles and Magisk modules. GitHub’s Source code ZIP is for developers. [Manager patch sources guide](https://github.com/MorpheApp/morphe-manager/blob/main/docs/patch-sources.md)

## Usage

In a build with HomeFilter integrated, open **Settings → Morphe → Feed → Keyword filter → Statistics → 首页订阅频道过滤**. The patch dialog currently uses Simplified Chinese.

1. Wait for **已同步 N 个订阅频道** (N channels synced). Use **查看频道** to inspect the list.
2. Enable **屏蔽全部已关注作者** to follow subscriptions and unsubscriptions automatically. For a custom list, switch it off, tap **选择频道**, search and check channels, then tap **确定**.
3. Set **过滤概率** (filter probability), tap **保存** (Save) and pull to refresh Home.

| Probability | Effect on Home videos from selected channels |
| --- | --- |
| 0% | Disable filtering and keep your selection |
| 50% | Sample eligible videos. The proportion varies across screens |
| 100% | Hide all matching regular video cards |

**全选** (Select all) with an empty search restores automatic following. With a search query it selects only the results. Filtering leaves account subscriptions, search results and the Subscriptions feed unchanged. Morphe has separate controls under **Shorts → Hide Shorts**.

## Synchronization and privacy

- The patch uses the current Morphe session to read YouTube’s `FEchannels` list. It keeps channel names, selections and probability in app preferences. No manual token or separate sync service is required.
- A complete sync updates the local list. Cancel discards unsaved changes to the switch, choices and probability. If only part of the list loads, the dialog offers to merge recognized channels into the existing list on Save.
- Optional CSV import expects three columns in order, channel ID, channel URL and channel name. Keep personal lists, account details and request logs out of public issues and commits.
- If no list loads, confirm you are signed in, refresh Home and reopen the dialog. The sync status tells you whether channels loaded. The percentage only indicates your saved setting.

## Development

The [build and integration guide](docs/build.en.md) covers standalone compilation, local upgrades, four Morphe integration points and verification.

Version 1.4.1 handles direct and nested navigation commands in Android channel rows and skips sort and reload actions during pagination. Internal YouTube responses can change. Other app versions and card layouts need separate testing.

This is an independent community project. Thanks to [Morphe](https://github.com/MorpheApp/morphe-patches) for the settings and filtering framework.
