#!/usr/bin/env python3
"""Run local receipt gate from any directory. Does not approve stage."""
import subprocess,sys
from pathlib import Path
root=Path(__file__).resolve().parents[3]
raise SystemExit(subprocess.call([sys.executable,str(root/'scripts/pipeline.py'),'verify','05_city_corridor']))
