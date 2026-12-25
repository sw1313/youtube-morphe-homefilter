"""Write a four-file smali overlay for a compatible Morphe extension."""
import argparse
import re
from pathlib import Path

PREFIX = "app/morphe/extension/"
SHARED = "L" + PREFIX + "shared/patches/components/"
CONTROL = "L" + PREFIX + "youtube/patches/components/HomeControl;->"
CONTEXT = SHARED + "ContextInterface;"
GROUP = SHARED + "StringFilterGroup;"
CARD = "card(Ljava/lang/Object;" + CONTEXT + "Ljava/lang/CharSequence;[B)Z"
FILTER = ("isFiltered(" + CONTEXT + "Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;[B"
          + SHARED + "BufferAsciiStrings;" + GROUP + SHARED + "Filter$FilterContentType;I)Z")
HOOKS = [
    ("youtube/settings/preference/KeywordContentStatsPreferenceCategory", "buildRows()V",
     "attach(Landroid/preference/PreferenceGroup;)V"),
    ("youtube/patches/components/KeywordContentFilter", "onElementLoaded([B)[B",
     "observeChannel([B)V"),
    ("shared/innertube/utils/AuthUtils", "setRequestHeaders(Ljava/lang/String;Ljava/util/Map;)V",
     "subscriptionEvent(Ljava/lang/String;)V"),
    ("shared/patches/components/BufferPhraseFilter", FILTER, CARD),
]


def insert(source, signature, hook):
    methods = list(re.finditer(r"^\.method [^\n]+ " + re.escape(signature) +
                               r"\n.*?^\.end method", source, re.M | re.S))
    if len(methods) != 1:
        raise ValueError("Expected one method " + signature)
    method = methods[0]
    body = method.group()
    if CONTROL + hook in body:
        return source
    if CONTROL in body:
        raise ValueError("Unexpected HomeFilter integration in " + signature)
    if hook == CARD:
        # Reuse the host's existing branch target and scratch register.
        anchor = ("    invoke-virtual {p3, p4}, L" + PREFIX +
                  "shared/StringTrieSearch;->matches(Ljava/lang/Object;)Z")
        pattern = re.escape(anchor) + r"\s+move-result p3\s+if-nez p3, (:\w+)"
        match = re.search(pattern, body)
        if not match or not re.match(r"\s*" + re.escape(match[1]) + r"\s+invoke-virtual \{p0\}, [^\n]+->reparseIfNeeded\(\)V", body[match.end():]):
            raise ValueError("Unrecognized filter branches. Inspect the host before porting.")
        pos = match.end()
        code = ("\n\n    invoke-static {p0, p1, p4, p5}, " + CONTROL + hook +
                "\n\n    move-result p3\n\n    if-eqz p3, " + match[1] + "\n\n    return p3")
    else:
        # Insert after method annotations, before the first executable instruction.
        lines = body.splitlines(keepends=True)
        pos = len(lines[0])
        in_annotation = False
        for line in lines[1:]:
            stripped = line.strip()
            if stripped.startswith(".annotation "):
                in_annotation = True
            if not in_annotation and stripped and not stripped.startswith((".registers ", ".locals ", ".param ", ".end param", "#")):
                break
            pos += len(line)
            if stripped.startswith(".end annotation"):
                in_annotation = False
        if not re.search(r"\.(registers|locals) \d+", body[:pos]):
            raise ValueError("No registers in " + signature)
        code = "    invoke-static {p0}, " + CONTROL + hook + "\n\n"
    index = method.start() + pos
    return source[:index] + code + source[index:]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("roots", type=Path, nargs="+", help="Baksmali roots, each containing app/")
    args = parser.parse_args()
    output = Path("build/overlay")
    files = {}
    for name, signature, hook in HOOKS:
        relative = Path(PREFIX + name + ".smali")
        paths = [r / relative for r in args.roots if (r / relative).is_file()]
        if len(paths) != 1:
            raise SystemExit("Expected exactly one host file for " + name)
        path = paths[0]
        source = path.read_text(encoding="utf-8")
        files[output / relative] = insert(source, signature, hook)
        print(path, "already hooked" if CONTROL + hook in source else "hook added")
    for path, data in files.items():
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(data, encoding="utf-8")
    print("Review", output, "and merge each file into the corresponding host DEX tree.")


if __name__ == "__main__":
    main()
