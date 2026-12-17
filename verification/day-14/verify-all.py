"""Recompile each pinned study, rerun the assertions, and compare the trace."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import shutil
import subprocess

root = Path(__file__).resolve().parent
for study in sorted((root / "studies").iterdir()):
    with TemporaryDirectory() as tmp:
        files = sorted(study.glob("*.sv"))
        for file in files:
            shutil.copyfile(file, Path(tmp) / file.name)
        result = subprocess.run(["iverilog", "-g2012", "-s", "tb", "-o", "sim", *(file.name for file in files)],
                                cwd=tmp, capture_output=True)
        compiled = Path(tmp) / "sim"
        cleanup_fault = (os.name == "nt" and result.returncode == 3221225477 and not result.stderr.strip()
                         and compiled.is_file() and compiled.stat().st_size > 0)
        if result.returncode and not cleanup_fault:
            raise RuntimeError(f"{study.name}: {result.stderr.decode(errors='replace')}")
        log = subprocess.check_output(["vvp", "sim"], cwd=tmp, text=True)
    expected = (study / "vectors.csv").read_text(encoding="utf-8").splitlines()[1:]
    assert [line.removeprefix("ROW ") for line in log.splitlines() if line.startswith("ROW ")] == expected, study.name
    assert f"PASS {study.name}: {len(expected)} vectors" in log, study.name
    print(f"{study.name}: {len(expected)} trace rows PASS")
