"""Update a compatible, already integrated HomeFilter Magisk module locally."""
import argparse
import copy
import re
import shutil
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

TARGET = "classes17.dex"
PAYLOAD = Path("build/patch/homefilter.dex")


def upgrade(source, destination):
    if destination.exists():
        raise FileExistsError("Choose an unused output filename")
    payload = PAYLOAD.read_bytes()
    with TemporaryDirectory() as tmp, ZipFile(source) as original:
        apk = Path(tmp) / "base.apk"
        output = Path(tmp) / "updated.zip"
        metadata = original.read("module.prop").decode("utf-8")
        if not re.search(r"^version=.*HomeFilter 1\.(?:3(?:\.1)?|4)\)", metadata, re.M):
            raise ValueError("Expected a HomeFilter 1.3, 1.3.1 or 1.4 module")
        metadata = re.sub(r"HomeFilter 1\.[\d.]+\)", "HomeFilter 1.4.1)", metadata)
        metadata = re.sub(r"^versionCode=\d+", "versionCode=41", metadata, flags=re.M)
        metadata = metadata.replace("订阅源", "信息流")
        with original.open("base.apk") as src, apk.open("wb") as dst:
            shutil.copyfileobj(src, dst)

        # Only the last entry may be replaced. Preserve offsets for all other
        # entries, including uncompressed Android resources and native libraries.
        with ZipFile(apk, "a") as host:
            info = host.getinfo(TARGET)
            offsets = {i.filename: i.header_offset for i in host.infolist()}
            if (host.infolist()[-1] is not info or max(offsets.values()) != info.header_offset
                    or len(offsets) != len(host.infolist())):
                raise ValueError("Unexpected APK layout")
            control = b"Lapp/morphe/extension/youtube/patches/components/HomeControl;"
            for name in (TARGET, "classes14.dex", "classes15.dex"):
                if control not in host.read(name):
                    raise ValueError("Missing HomeFilter integration in " + name)
            old = Path(tmp) / TARGET
            old.write_bytes(host.read(TARGET))
            classes = subprocess.check_output([
                "java", "-cp", "build/lib/*", "org.jf.baksmali.Main",
                "list", "classes", str(old)
            ], text=True).splitlines()
            prefix = "Lapp/morphe/extension/youtube/patches/components/"
            if not classes or any(not re.fullmatch(
                    prefix + r"(HomeControl|HomeSampler|HomeSync|HomeDialog|SyncResult|SubscriptionChoices)(\$[^;]*)?;",
                    name) for name in classes):
                raise ValueError("Refusing to replace a DEX containing unrelated classes")
            host.start_dir = info.header_offset
            host.filelist.pop()
            del host.NameToInfo[TARGET]
            host.writestr(info, payload, compresslevel=9)
        with ZipFile(apk) as updated:
            if ({i.filename: i.header_offset for i in updated.infolist()} != offsets
                    or updated.read(TARGET) != payload or updated.testzip() is not None):
                raise ValueError("APK verification failed")

        with ZipFile(output, "w") as module:
            for entry in original.infolist():
                if entry.filename == "base.apk":
                    data = apk.read_bytes()
                elif entry.filename == "module.prop":
                    data = metadata.encode("utf-8")
                else:
                    data = original.read(entry)
                module.writestr(copy.copy(entry), data, compresslevel=6)
        with ZipFile(output) as check:
            if check.testzip() or check.read("base.apk") != apk.read_bytes():
                raise ValueError("Module verification failed")
        with output.open("rb") as src, destination.open("xb") as dst:
            shutil.copyfileobj(src, dst)
    print("Created", destination)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    upgrade(args.source, args.destination)
