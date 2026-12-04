#!/usr/bin/env python3
"""Inspect course inputs, IP configuration, and optional RTL structure."""

import argparse
import json
import re
import shutil
import subprocess
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--iverilog", default=shutil.which("iverilog"))
    parser.add_argument("--ivl-path")
    parser.add_argument("--report", type=Path, default=Path("build/source-checks.json"))
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    report = {"scope": "Input and source-structure checks. No functional simulation, synthesis, or FPGA run.", "vectors": [], "ip": [], "rtl": []}
    for path in sorted((root / "data").glob("*.hex")):
        tokens = path.read_text().split()
        assert len(tokens) == 512 * 512, path
        assert all(re.fullmatch(r"[0-9a-fA-F]{1,2}", x) for x in tokens), path
        values = [int(x, 16) for x in tokens]
        report["vectors"].append({"path": str(path.relative_to(root)), "samples": len(values), "min": min(values), "max": max(values), "status": "passed"})
    ns = {"s": "http://www.spiritconsortium.org/XMLSchema/SPIRIT/1685-2009"}
    for path in sorted((root / "labs").glob("*/ip/*.xci")):
        tree = ET.parse(path)
        values = {e.attrib["{" + ns["s"] + "}referenceId"]: e.text for e in tree.findall(".//s:configurableElementValue", ns)}
        keys = ["PARAM_VALUE.Memory_Type", "PARAM_VALUE.Write_Width_A", "PARAM_VALUE.Write_Depth_A", "PARAM_VALUE.Operating_Mode_A", "PARAM_VALUE.Enable_A", "PARAM_VALUE.Register_PortA_Output_of_Memory_Primitives", "MODELPARAM_VALUE.C_READ_LATENCY_A", "MODELPARAM_VALUE.C_HAS_MEM_OUTPUT_REGS_A"]
        report["ip"].append({"path": str(path.relative_to(root)), "settings": {k: values[k] for k in keys}})
        assert values["PARAM_VALUE.Write_Width_A"] == "8" and values["PARAM_VALUE.Write_Depth_A"] == "512"
    targets = []
    for lab in ("average-filter", "median-filter"):
        files = [str(p.relative_to(root)) for p in sorted((root / "labs" / lab / "rtl").glob("*.v"))]
        files.append(f"labs/{lab}/sim/tb_top.v")
        targets.append({"name": lab, "top": "tb_top", "files": files})
    targets.append({"name": "image-simulator-answer", "top": "tb_top", "files": ["labs/average-filter/rtl/top.v", "labs/image-simulator/answer/tb_top.v"]})
    targets.append({"name": "image-simulator-starter", "top": "tb_top", "files": ["labs/image-simulator/starter/tb_filter_example.v"]})
    command = [args.iverilog] if args.iverilog else []
    if command and args.ivl_path:
        command.extend(["-B", args.ivl_path])
    if command:
        version = subprocess.run(command + ["-V"], capture_output=True, text=True, check=True)
        report["iverilog_version"] = version.stdout.splitlines()[0]
    report["rtl_method"] = "Icarus Verilog -g2012 -i -t null. Missing modules are allowed, including the vendor BRAM and the starter exercise's design."
    with tempfile.TemporaryDirectory(prefix="hdl-course-check-") as temporary:
        for target in targets:
            if not command:
                report["rtl"].append({**target, "status": "not_checked"})
                continue
            result = subprocess.run(command + ["-g2012", "-i", "-t", "null", "-o", str(Path(temporary) / "out"), "-s", target["top"], *target["files"]], cwd=root, capture_output=True, text=True, timeout=30)
            report["rtl"].append({**target, "status": "passed" if result.returncode == 0 else "failed", "diagnostics": result.stderr + result.stdout})
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"vectors": report["vectors"], "rtl": [{"name": x["name"], "status": x["status"]} for x in report["rtl"]]}))
    raise SystemExit(1 if any(x["status"] == "failed" for x in report["rtl"]) else 0)


if __name__ == "__main__":
    main()
