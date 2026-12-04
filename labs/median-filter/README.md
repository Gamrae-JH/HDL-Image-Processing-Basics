# Median filter

A 3 × 3 streaming grayscale filter. Two line buffers and pixel-delay registers form a nine-pixel neighborhood. Registered compare-and-swap units feed the median network.

![Median-filter architecture](../../assets/diagrams/median-filter.png)

| File | Role |
| --- | --- |
| [rtl/top.v](rtl/top.v) | Neighborhood assembly and valid-signal pipeline |
| [rtl/BRAM.v](rtl/BRAM.v) | Line-buffer addressing and write enables |
| [rtl/sorter.v](rtl/sorter.v) | Registered minimum and maximum of two pixels |
| [rtl/sorting_network.v](rtl/sorting_network.v) | Nine-input median network |
| [sim/tb_top.v](sim/tb_top.v) | Input stream and PGM output |
| [ip/BRAM1RW512x8.xci](ip/BRAM1RW512x8.xci) | Saved memory IP configuration |

The input is [data/noise.hex](../../data/noise.hex). The unchanged testbench reads `noise.txt` and writes `outpgm_1.pgm`. Follow [setup](../../docs/setup.md) in a project separate from the average filter.

Inputs: `clk`, active-low `rst`, `fval`, `lval`, and `Y[7:0]`. Outputs: `MED[7:0]`, `ofval`, and `olval`.

After the average-filter course, trace the [sorting network](../../assets/diagrams/sorting-network.png) and [circuit diagram](../../assets/diagrams/median-filter-circuit.png). Explain how the valid signals remain aligned with the output pixels and compare the median operation with the arithmetic average.
