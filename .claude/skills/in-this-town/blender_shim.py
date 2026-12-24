"""Minimal `blender` command on top of the PyPI bpy package (blender.org is not reachable from a cloud session)."""
import os
import runpy
import sys

import bpy  # noqa: F401

a = sys.argv[1:]
pre = a[:a.index("--")] if "--" in a else a
sys.argv = ["blender"] + a
for i, x in enumerate(pre):
    if x in ("--python", "-P"):
        sys.path.insert(0, os.path.dirname(os.path.abspath(pre[i + 1])))
        runpy.run_path(pre[i + 1], run_name="__main__")
    elif x == "--python-expr":
        exec(pre[i + 1], {"__name__": "__main__"})
