# Build and integrate HomeFilter 1.4.1

[Overview](../README.en.md) · [简体中文](build.zh-CN.md)

## Standalone build

Install JDK 17, Gradle, Python 3.11, Android SDK Platform 35 and Build Tools 36.0.0. Set `ANDROID_HOME` to the SDK root. Put `java`, `javac`, `gradle` and `python` on PATH. The build was tested with Gradle 9.4.1. Set `BUILD_TOOLS` to select a different installed Build Tools version.

Run these commands at the repository root.

```sh
gradle deps
python build.py
```

Gradle fetches tooling and test dependencies from Maven Central. The Python script runs eight offline tests and produces `build/patch/homefilter.dex` and `build/patch/smali/`. No device is required. The DEX is an integration artifact. Compile-only declarations in `stubs/` stay out of the payload.

| Path | Responsibility |
| --- | --- |
| `src/HomeDialog.java` | Dialog, sync progress, probability, channel search and selection |
| `src/HomeSync.java` | Subscription requests, channel recognition and pagination |
| `src/SyncResult.java` | Empty-list checks and synchronization writes |
| `smali/` | Existing custom settings, card filtering, sampling, CSV and event handling |
| `tests/ParserTest.java` | Synthetic fixtures covering empty results, pagination, nested commands and partial responses |

## Build the Manager bundle

After running `python build.py`, switch to JDK 21 and point `GRADLE_HOME` to Gradle 9.4.1. Download the all-in-one JAR from [Morphe Desktop 2.8.0](https://github.com/MorpheApp/morphe-desktop/releases/tag/v2.8.0) and substitute its path below.

```sh
python manager/bundle.py /path/to/morphe-desktop-2.8.0-all.jar
```

The output is `build/manager/homefilter-1.4.1.mpp`. The script extracts a compile-time API from the local desktop JAR, compiles the entry point with Gradle’s Kotlin compiler, builds the Android patch code with D8 and lists the resulting patch with Desktop. The bundle includes desktop and Android entry points plus the custom extension. The generated `build/manager/patches-bundle.json` is remote-source metadata for this repository. Adjust the repository, author and version before publishing a fork.

The Manager integration in `manager/HomeFilterPatch.kt` waits for other patches to load their extensions before modifying the four host methods. It fails if the required hooks are missing. The legacy module and manual integration paths below are alternatives to the Manager workflow.

## Upgrade an existing module

For a HomeFilter 1.3, 1.3.1 or 1.4 module from the same series, keep the original ZIP as a backup. Complete the standalone build, then run the following command with your input and output filenames.

```sh
python tools/upgrade.py old-module.zip build/HomeFilter-1.4.1.zip
```

The input must already have the four hooks and a dedicated `classes17.dex` as the last entry of `base.apk`. The tool checks the layout and patch classes, updates the module version and payload, then verifies APK offsets and ZIP integrity. The existing installer is retained. The original module framework comes from a kmdtaufik release and is excluded from this repository.

For the tested module layout, install the complete locally generated ZIP with Magisk and reopen YouTube after a successful mount. Check the installation log for `Mount failed`. The mounted `base.apk` is unsuitable for standalone installation.

## Integrate into a compatible Morphe build

This route assumes an existing Android packaging workflow. Disassemble your own Morphe build with baksmali. Each input root should contain `app/` directly. The example uses the two roots from the tested build.

```sh
python tools/hooks.py smali_classes14 smali_classes15
```

Review the four generated files under `build/overlay/` and merge each one back into its original DEX source tree. Either add `build/patch/homefilter.dex` as the next consecutive DEX in the app or merge the generated patch smali. Use only one method. The host must supply Morphe dialog, session, request and video parsing APIs. Check method signatures, access levels and register layouts before assembling, aligning and deploying with your own tools. Compatibility with other Morphe builds needs verification.

| Host method | Patch call |
| --- | --- |
| `KeywordContentStatsPreferenceCategory.buildRows` | `HomeControl.attach` adds the preference |
| `KeywordContentFilter.onElementLoaded` | `HomeControl.observeChannel` recognizes channels |
| `AuthUtils.setRequestHeaders` | `HomeControl.subscriptionEvent` uses the request URL argument to detect subscription changes |
| `BufferPhraseFilter.isFiltered` | `HomeControl.card` evaluates eligible Home videos |

## Device checks

Confirm that sync succeeds and names appear in the picker. Set the probability to 100%, refresh Home and check for regular video cards from selected channels. Check Search and Subscriptions separately. Set 0% to disable filtering. Recommendations can change on refresh. The process-local counter measures filter hits and may include repeated videos.

Version 1.4.1 was checked for list loading and selection on the combination described in the overview. The offline suite uses synthetic data. Verify with a real device before relying on a new host version. Include app versions, reproduction steps and redacted status messages in issue reports.
