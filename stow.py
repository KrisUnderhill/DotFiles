#!/bin/python
import argparse
from pathlib import Path
import shutil
import tempfile
import subprocess
import os

#Filename, Path
Locations = {
    "gitconfig": "~/.gitconfig",
    "tmux.conf": "~/.tmux.conf",
    "vimrc": "~/.vimrc",
    "nvim.init.lua": "~/.config/nvim/init.lua",
    "nvim-basic.init.lua": "~/.config/nvim-basic/init.lua",
}

def parse():
    parser = argparse.ArgumentParser(
        prog="DotFiles stow",
        description="Collect all dotfiles for commit or disperse all dotfiles for use"
    )
    group = parser.add_mutually_exclusive_group()
    group.add_argument("-c",
                       "--collect",
                       action="store_true",
                       help="Collect all dotfiles from install locations into the repo")
    group.add_argument("-d",
                       "--distribute",
                       action="store_true",
                       help="Distribute all dotfiles to their install locations")
    group.add_argument("-p",
                       "--patch",
                       action="store_true",
                       help="Distribute all dotfiles to their install locations")
    group.add_argument("--diff",
                       action="store_true",
                       help="Compare files")

    return parser.parse_args()

def collect():
    for file, path in Locations.items(): 
        f = Path(path).expanduser()
        if f.exists():
            patch = Path("patches", (file + ".patch"))
            if patch.exists():
                with tempfile.TemporaryDirectory() as td:
                    tf = Path(td, file)
                    shutil.copy(f, tf)
                    try:
                        ret = subprocess.run(["patch", "-R", tf, patch], capture_output=True)
                        ret.check_returncode()
                    except subprocess.CalledProcessError:
                        raise Exception("Failed patching {}".format(patch))
                    shutil.copy(tf, file)
            else:
                shutil.copy(f, file)

def distribute():
    for file, path in Locations.items():
        f = Path(path).expanduser()
        patch = Path("patches", (file + ".patch"))
        if patch.exists():
            with tempfile.TemporaryDirectory() as td:
                tf = Path(td, file)
                shutil.copy(file, tf)
                ret = subprocess.run(["patch", tf, patch], capture_output=True)
                ret.check_returncode()
                shutil.copy(tf, f)
        else:
            shutil.copy(file, f)

def patch():
    os.makedirs("patches", exist_ok=True)
    for file, path in Locations.items():
        f = Path(path).expanduser()
        ret = subprocess.run(["diff", file, f], capture_output=True)
        if ret.stdout:
            with open(Path("patches", (file + ".patch")), "wb") as patch:
                patch.write(ret.stdout)

def diff():
    for file, path in Locations.items():
        print(file, path)
        f = Path(path).expanduser()
        patch = Path("patches", (file + ".patch"))
        if patch.exists():
            with tempfile.TemporaryDirectory() as td:
                tf = Path(td, file)
                shutil.copy(file, tf)
                ret = subprocess.run(["patch", tf, patch], capture_output=True)
                ret.check_returncode()
                subprocess.run(["diff", f, tf])
        else:
            subprocess.run(["diff", f, file])

def main():
    mode = parse()
    if mode.collect:
        collect()
    elif mode.distribute:
        distribute()
    elif mode.patch:
        patch()
    elif mode.diff:
        diff()

if __name__ == "__main__":
    main()
