# Average filter

A 5 × 5 streaming grayscale filter. Four 512 × 8 line buffers provide previous rows. Vertical sums feed a sliding horizontal accumulator, followed by shift-and-add scaling.

![Average-filter architecture](../../assets/diagrams/average-filter.png)

| File | Role |
| --- | --- |
| [rtl/top.v](rtl/top.v) | Address generation, buffering, accumulation, and valid-signal delay |
| [sim/tb_top.v](sim/tb_top.v) | 512 × 512 input frame and PGM output |
| [ip/BRAM1RW512x8.xci](ip/BRAM1RW512x8.xci) | Saved memory IP configuration |

The input is [data/lenna.hex](../../data/lenna.hex). The unchanged testbench reads it as `lenna.txt` and writes `outImg.pgm`. Use [setup](../../docs/setup.md) to prepare a simulation project.

Inputs: `clk`, active-low `rst`, `fval`, `lval`, and `Y[7:0]`. Outputs: `avg[7:0]`, `ofval`, and `olval`.

Trace `y_addr`, `y_wren`, the line-buffer outputs, `Vsum`, `Sum1`, and the delayed valid signals. The output scaling is `(Sum1 >> 5) + (Sum1 >> 7) + (Sum1 >> 10)`. Each shift truncates independently; it is an approximation to division by 25.

Use lessons 9–14 to work through the stages. For comparisons with the software reference, account for [memory mode, latency, border handling, and rounding](../../docs/course-notes.md).
