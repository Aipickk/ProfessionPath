#!/usr/bin/env python3
"""Copies the verified data of the 12 Aipickk profession assistants into
Profession Path. Each file keeps its content unchanged; only its first line
changes so that it fills its own profession table instead of the addon's
namespace:

    local _, ns = ...
becomes
    local _, PP = ...
    local ns = PP.Profession("Tailoring")
"""
import os, re, sys, shutil

SRC = sys.argv[1]   # folder with the 12 cloned repositories
DST = sys.argv[2]   # ProfessionPath addon folder

PROFS = [
    # key, repository, data files (in load order)
    ("Alchemy", "AlchemyAssistant", ["Data.lua", "CampData.lua"]),
    ("Blacksmithing", "BlacksmithingAssistant", ["Data.lua", "CampData.lua"]),
    ("Enchanting", "EnchantingAssistant", ["Data.lua", "CampData.lua"]),
    ("Engineering", "EngineeringAssistant", ["Data.lua", "Schematics.lua", "CampData.lua"]),
    ("Leatherworking", "LeatherworkingAssistant", ["Data.lua", "Patterns.lua", "CampData.lua"]),
    ("Tailoring", "TailoringAssistant", ["Data.lua", "CampData.lua"]),
    ("Herbalism", "HerbalismAssistant", ["Data.lua", "Items.lua", "Herbs.lua"]),
    ("Mining", "MiningAssistant", ["Data.lua", "Items.lua", "Veins.lua"]),
    ("Skinning", "SkinningAssistant", ["Data.lua", "Items.lua", "Materials.lua"]),
    ("Cooking", "CookingAssistant", ["Data.lua", "Dishes.lua", "CampData.lua"]),
    ("FirstAid", "FirstAidAssistant", ["Data.lua", "CampData.lua"]),
    ("Fishing", "FishingAssistant", ["Data.lua", "Items.lua", "Catches.lua"]),
]
LOCALES = ["Locales/enUS.lua", "Locales/frFR.lua", "Locales/NamesFR.lua"]
EXTRA_LOCALES = {"Skinning": ["Locales/MobNamesFR.lua"]}

FIRST = "local _, ns = ..."


def version(repo):
    for name in os.listdir(os.path.join(SRC, repo)):
        if name.endswith(".toc"):
            with open(os.path.join(SRC, repo, name), encoding="utf-8") as f:
                m = re.search(r"^## Version:\s*(\S+)", f.read(), re.M)
                return m.group(1) if m else "?"
    return "?"


def main():
    out_dir = os.path.join(DST, "Data")
    if os.path.isdir(out_dir):
        shutil.rmtree(out_dir)
    toc = []
    for key, repo, files in PROFS:
        ver = version(repo)
        for rel in LOCALES + EXTRA_LOCALES.get(key, []) + files:
            src = os.path.join(SRC, repo, rel)
            with open(src, encoding="utf-8") as f:
                text = f.read()
            lines = text.split("\n")
            if lines[0].strip() != FIRST:
                raise SystemExit("unexpected first line in %s: %r" % (src, lines[0]))
            head = [
                "local _, PP = ...",
                'local ns = PP.Profession("%s")' % key,
                "-- Copied without changes from %s %s (%s): do not edit here." % (repo, ver, rel),
            ]
            body = "\n".join(head + lines[1:])
            dest_rel = os.path.join("Data", key, os.path.basename(rel))
            os.makedirs(os.path.dirname(os.path.join(DST, dest_rel)), exist_ok=True)
            with open(os.path.join(DST, dest_rel), "w", encoding="utf-8", newline="\n") as f:
                f.write(body)
            toc.append(dest_rel.replace("/", "\\"))
        print("%-15s %-24s %s" % (key, repo, ver))
    with open(os.path.join(DST, "Data", "files.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(toc) + "\n")


main()
