# HDL Image Processing Basics

An introductory course for new lab members. Start with image representation and camera timing, build a software reference, then implement a streaming image filter in Verilog.

**14 lessons · 2 filter labs · 512 × 512 grayscale input**

The original handouts are in Korean. Navigation and lab notes are in English.

## Learning path

| Stage | Lessons | Work |
| --- | --- | --- |
| Image and video basics | 1–2 | Color representation, subsampling, camera signals |
| Software model | 3–4 | OpenCV filtering and explicit pixel loops |
| Hardware architecture | 5–8 | Line buffers, accumulators, and an image testbench |
| RTL and simulation | 9–14 | Address generation, vertical sums, and an average filter |

Start with the [lesson index](lectures/README.md). Each lesson links to a PDF and its original HWP source.

## Labs

- [Image simulator](labs/image-simulator/README.md): adapt the supplied video testbench.
- [Average filter](labs/average-filter/README.md): a 5 × 5 streaming filter with four line buffers.
- [Median filter](labs/median-filter/README.md): a 3 × 3 neighborhood and pipelined sorting network.

Both filter labs retain the original RTL, testbench, and Block Memory Generator configuration. They use the same `top` and `tb_top` module names, so build each lab in a separate project.

## Start

Read the [setup notes](docs/setup.md), then prepare the input filenames expected by the testbenches:

```sh
python3 -B tools/prepare_inputs.py
```

The inputs are placed under `build/`. Follow the lab instructions to add the RTL, testbench, and memory IP to Vivado. The saved projects used Vivado 2020.2; generated IP products are rebuilt locally.

[Course notes](docs/course-notes.md) cover memory-mode differences, arithmetic precision, and signal naming in the original material. [Validation](docs/validation.md) records what has been checked.

## Contents

| Directory | Contents |
| --- | --- |
| [lectures/](lectures/) | 14 handouts, PDF copies, and the clock reference |
| [labs/](labs/) | Instructor examples, exercise starter, and a separate answer |
| [data/](data/) | Sample images and hexadecimal pixel vectors |
| [assets/diagrams/](assets/diagrams/) | Original architecture and sorting-network diagrams |
| [provenance/](provenance/) | Source mapping, conversion records, and checksums |
