# Validation

The copied source files are unchanged. Checks cover archive integrity, input format, IP configuration, and limited RTL structure.

## Inputs and RTL

Both hexadecimal vectors contain exactly 262,144 values in the 8-bit range. Both retained IP configurations specify a 512 × 8 single-port memory.

Tool: `Icarus Verilog version 12.0 (stable) ()`. The source sets were checked separately using `-g2012 -i -t null`.

| Source set | Structure check |
| --- | --- |
| average-filter | passed |
| median-filter | passed |
| image-simulator-answer | passed |
| image-simulator-starter | passed |

The `-i` option permits missing modules. In these checks, the generated vendor BRAM model is absent; the starter exercise's design is also absent. A pass records parsing and partial elaboration only. It does not establish memory behavior, pixel accuracy, or a complete simulation result.

The original Vivado behavioral simulation, synthesis, and FPGA implementation were not rerun. Exact source lists, diagnostics, input ranges, and IP settings are in [source-checks.json](source-checks.json).

## Recheck

```sh
python3 -B tools/verify.py
python3 -B tools/check_course.py
```

`check_course.py` writes its report to `build/source-checks.json`. If Icarus Verilog is unavailable, RTL checks are recorded as `not_checked`; vector and IP checks still run. The checked-in report records the preparation run.
