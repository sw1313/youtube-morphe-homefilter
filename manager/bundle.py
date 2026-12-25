"""Package the standalone HomeFilter DEX as a local Morphe Manager source."""
import argparse
import json
from datetime import datetime, timezone
import os
import shutil
import subprocess
import time
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
VERSION = "1.4.1"
REPO = "https://github.com/sw1313/youtube-morphe-homefilter"
ENTRY = "io.github.sw1313.homefilter.HomeFilterPatchKt"
WORK = ROOT / "build/manager"


def run(*args):
    subprocess.run(list(map(str, args)), check=True)


def build(desktop):
    sdk = Path(os.environ["ANDROID_HOME"])
    d8 = sdk / "build-tools" / os.environ.get("BUILD_TOOLS", "36.0.0") / (
        "d8.bat" if os.name == "nt" else "d8")
    android = sdk / "platforms/android-35/android.jar"
    extension = ROOT / "build/patch/homefilter.dex"
    if not extension.is_file():
        raise SystemExit("Run python build.py first.")
    WORK.mkdir(parents=True, exist_ok=True)
    # Use only the patcher API for compilation. Never embed the desktop app.
    api = WORK / "api.jar"
    with ZipFile(desktop) as src, ZipFile(api, "w") as out:
        for name in src.namelist():
            if name.startswith(("app/morphe/patcher/", "com/android/tools/smali/")) or (
                    name == "META-INF/morphe-patcher.kotlin_module"):
                out.writestr(name, src.read(name))
    gradle = os.environ.get("GRADLE_HOME")
    if not gradle:
        gradle = Path(shutil.which("gradle")).resolve().parents[1]
    lib = Path(gradle) / "lib"
    stdlib = next(lib.glob("kotlin-stdlib-2.*.jar"))
    jar = WORK / "patch.jar"
    run("java", "-cp", lib / "*", "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler",
        "-language-version", "2.2", "-no-stdlib", "-no-reflect", "-jvm-target", "17", "-Xlambdas=class",
        "-Xsam-conversions=class", "-classpath", os.pathsep.join(map(str, (stdlib, api))),
        "-d", jar, ROOT / "manager/HomeFilterPatch.kt")
    run(d8, "--min-api", "26", "--lib", android, "--classpath", api,
        "--classpath", stdlib, "--output", WORK, jar)
    stamp = int(time.time() * 1000)
    manifest = [
        "Manifest-Version: 1.0", "Name: HomeFilter by sw1313",
        "Description: Subscription channel filtering for the YouTube Home feed",
        f"Version: {VERSION}", f"Timestamp: {stamp}",
        f"Source: {REPO}", "Author: sw1313", f"Website: {REPO}",
        "Patcher-Version: 2.9.0", "", ""
    ]
    output = WORK / f"homefilter-{VERSION}.mpp"
    with ZipFile(output, "w", ZIP_DEFLATED) as out, ZipFile(jar) as kotlin:
        out.writestr("META-INF/MANIFEST.MF", "\r\n".join(manifest))
        out.writestr("META-INF/morphe/patch-classes", f"version=1\nmax-class-file-version=61\n{ENTRY}\n")
        for name in kotlin.namelist():
            if name.startswith("io/github/sw1313/homefilter/") and name.endswith(".class"):
                out.writestr(name, kotlin.read(name))
        out.write(WORK / "classes.dex", "classes.dex")
        out.write(extension, "extensions/sw1313-homefilter.mpe")
    run("java", "-jar", desktop, "list-patches", "--patches=" + str(output),
        "-f", "com.google.android.youtube", "-p", "-v")
    metadata = {
        "version": VERSION,
        "download_url": f"{REPO}/releases/download/v{VERSION}/{output.name}",
        "created_at": datetime.fromtimestamp(stamp / 1000, timezone.utc).strftime("%Y-%m-%dT%H:%M:%S"),
        "description": (
            "HomeFilter for YouTube. In Expert mode select the official Morphe defaults and HomeFilter together. "
            "首页订阅频道过滤。请在专家模式下同时选择官方 Morphe 推荐补丁与 HomeFilter。"
        ),
    }
    (WORK / "patches-bundle.json").write_text(
        json.dumps(metadata, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print(output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("desktop", type=Path, help="Morphe Desktop 2.8.0 all-in-one JAR")
    build(parser.parse_args().desktop.resolve())
