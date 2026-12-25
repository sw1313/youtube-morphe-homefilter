"""Compile the HomeFilter payload and run offline tests. No device or account needed."""
import os
import shutil
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
os.chdir(ROOT)
SDK = os.environ.get("ANDROID_HOME") or os.environ.get("ANDROID_SDK_ROOT")
if not SDK:
    raise SystemExit("Set ANDROID_HOME to the Android SDK directory.")
TOOLS = Path(SDK) / "build-tools" / os.environ.get("BUILD_TOOLS", "36.0.0")
ANDROID = Path(SDK) / "platforms/android-35/android.jar"
D8 = TOOLS / ("d8.bat" if os.name == "nt" else "d8")
OUT = Path("build/patch")
CLASSES = OUT / "classes"
LIBS = "build/lib/*"
PKG = Path("app/morphe/extension/youtube/patches/components")


def run(*args):
    subprocess.run([str(x) for x in args], check=True)


def sources(directory):
    return sorted(Path(directory).glob("*.java"))


def build():
    if not ANDROID.is_file() or not D8.is_file():
        raise SystemExit("Install Android platform 35 and Build Tools 36.0.0 or set BUILD_TOOLS.")
    if not Path("build/lib/smali-2.5.2.jar").is_file():
        raise SystemExit("Run gradle deps first.")
    if OUT.exists():
        shutil.rmtree(OUT)
    OUT.mkdir(parents=True)
    run("javac", "-encoding", "UTF-8", "--release", "8", "-cp", ANDROID,
        "-d", CLASSES, *sources("stubs"), *sources("src"))

    # Keep the JVM test runtime separate from the Android API stubs.
    cp = os.pathsep.join([str(CLASSES), LIBS, str(ANDROID)])
    run("javac", "-encoding", "UTF-8", "-cp", cp, "-d", CLASSES, *sources("tests"))
    run("java", "-cp", cp, "org.junit.runner.JUnitCore", str(PKG).replace(os.sep, ".") + ".ParserTest")

    # Only production classes go into D8. HomeControl and the sampler live in smali/.
    payload = [p for p in sorted((CLASSES / PKG).glob("*.class"))
               if p.name.startswith(("HomeDialog", "HomeSync", "SyncResult"))]
    run(D8, "--min-api", "28", "--lib", ANDROID, "--classpath", CLASSES,
        "--output", OUT, *payload)
    tree = OUT / "smali"
    run("java", "-cp", LIBS, "org.jf.baksmali.Main", "d", OUT / "classes.dex", "-o", tree)
    for source in Path("smali").glob("*.smali"):
        shutil.copyfile(source, tree / PKG / source.name)
    dex = OUT / "homefilter.dex"
    run("java", "-cp", LIBS, "org.jf.smali.Main", "a", tree, "-j", "1", "-a", "28", "-o", dex)
    print("Built", dex)


if __name__ == "__main__":
    build()
