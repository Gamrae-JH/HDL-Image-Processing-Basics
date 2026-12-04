# Lessons

Follow the original 1–14 sequence. Handouts are in Korean; this index gives the objective of each step. PDF copies are provided for reading in the browser. HWP files retain the original editable material.

| No. | Topic | Objective | Handout | Source |
| --- | --- | --- | --- | --- |
| 01 | YUV and YCbCr | Explain luminance, chrominance, and 4:4:4 / 4:2:2 / 4:2:0 subsampling. | [PDF](pdf/01-yuv.pdf) | [HWP](source/01-yuv.hwp) |
| 02 | Camera timing | Read pixel-clock, line-valid, and frame-valid timing. | [PDF](pdf/02-camera-timing.pdf) | [HWP](source/02-camera-timing.hwp) |
| 03 | Filtering with OpenCV | Apply a 5 × 5 grayscale box filter with zero padding using OpenCV. | [PDF](pdf/03-filtering-opencv.pdf) | [HWP](source/03-filtering-opencv.hwp) |
| 04 | Software reference model | Implement the same neighborhood operation with explicit pixel loops. | [PDF](pdf/04-filtering-software-simulator.pdf) | [HWP](source/04-filtering-software-simulator.hwp) |
| 05 | Hardware architecture I | Draw the address generator, four line buffers, and arithmetic datapath. | [PDF](pdf/05-average-filter-architecture-1.pdf) | [HWP](source/05-average-filter-architecture-1.hwp) |
| 06 | Hardware architecture II | Explain address progression, rotating write enables, and buffer outputs. | [PDF](pdf/06-average-filter-architecture-2.pdf) | [HWP](source/06-average-filter-architecture-2.hwp) |
| 07 | Hardware architecture III | Trace vertical sums and the sliding horizontal accumulator. | [PDF](pdf/07-average-filter-architecture-3.pdf) | [HWP](source/07-average-filter-architecture-3.hwp) |
| 08 | Image simulator | Adapt the 640 × 480 starter testbench to a 512 × 512 frame. | [PDF](pdf/08-image-simulator.pdf) | [HWP](source/08-image-simulator.hwp) |
| 09 | Address generator: RTL | Write the address generator in Verilog. | [PDF](pdf/09-address-generator-rtl.pdf) | [HWP](source/09-address-generator-rtl.hwp) |
| 10 | Address generator: simulation | Inspect address and write-enable behavior at the specified counter values. | [PDF](pdf/10-address-generator-simulation.pdf) | [HWP](source/10-address-generator-simulation.hwp) |
| 11 | Vertical sum: RTL | Implement the line buffers and vertical sum; explain the BRAM settings. | [PDF](pdf/11-vertical-sum-rtl.pdf) | [HWP](source/11-vertical-sum-rtl.hwp) |
| 12 | Vertical sum: simulation | Inspect line-buffer outputs and vertical-sum timing. | [PDF](pdf/12-vertical-sum-simulation.pdf) | [HWP](source/12-vertical-sum-simulation.hwp) |
| 13 | Average filter: RTL | Complete the streaming average-filter datapath. | [PDF](pdf/13-average-filter-rtl.pdf) | [HWP](source/13-average-filter-rtl.hwp) |
| 14 | Average filter: simulation | Check intermediate values and the output image against the software model. | [PDF](pdf/14-average-filter-simulation.pdf) | [HWP](source/14-average-filter-simulation.hwp) |

Use the [image-simulator exercise](../labs/image-simulator/README.md) for lesson 8 and the [average-filter lab](../labs/average-filter/README.md) for lessons 9–14. The [median-filter lab](../labs/median-filter/README.md) is a follow-on exercise.

[Clock timing diagram](reference/clock-timing.pdf) · [Course notes](../docs/course-notes.md) · [Format notes](../docs/format-notes.md)
