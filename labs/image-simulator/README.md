# Image simulator

Lesson 8 asks you to adapt a 640 × 480 video testbench to a 512 × 512 image.

Start with [tb_filter_example.v](starter/tb_filter_example.v). Work out the line and frame counters, blanking intervals, pixel-array bounds, PGM dimensions, and end-of-frame condition before opening the [supplied answer](answer/tb_top.v).

The starter connects an active-low `nrst` port. The answer and the saved filter implementations use an active-low port named `rst`. Keep the testbench and design interface consistent.

The 512 × 512 input is [data/lenna.hex](../../data/lenna.hex), staged as `lenna.txt` by `tools/prepare_inputs.py`. The answer can be used with the average-filter RTL and its memory IP in a separate simulation project. Do not compile the starter, answer, and lab testbench together; each declares `tb_top`.

[Lesson 8 PDF](../../lectures/pdf/08-image-simulator.pdf) · [Clock reference](../../lectures/reference/clock-timing.pdf) · [Setup](../../docs/setup.md)
