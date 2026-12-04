# Setup

Use a separate working directory for each filter. Both examples declare `top` and `tb_top`; loading them into one design creates name collisions.

## Software exercises

Lessons 3–4 use C++ and OpenCV. They ask you to write the code; completed student solutions are not part of this course repository. Use a 5 × 5 kernel, grayscale input, a centered anchor, and constant-zero borders. The handouts refer to [OpenCV 3.4.9 image filtering](https://docs.opencv.org/3.4.9/d4/d86/group__imgproc__filter.html).

The course PNG and RTL vectors are separate saved inputs. Use the exact hexadecimal vector when comparing against an RTL run; do not assume that a fresh PNG conversion reproduces every stored byte.

## Filter simulation

1. Create a Vivado RTL project for one lab under `build/`.
2. Add that lab's `rtl/*.v` files as design sources and `sim/tb_top.v` as the simulation source.
3. Add the lab's `ip/BRAM1RW512x8.xci` and generate its output products. The original configuration was saved with Vivado 2020.2. Inspect any upgrade changes if using another release.
4. Set the simulation top to `tb_top`. The design top is `top`.
5. Run `python3 -B tools/prepare_inputs.py` from the repository root. Put the resulting `lenna.txt` or `noise.txt` in the simulator's actual working directory, or add it as a simulation data file so the simulator copies it there.
6. Run behavioral simulation until the testbench reaches `$stop`. The average filter writes `outImg.pgm`; the median filter writes `outpgm_1.pgm` in the simulator's working directory.

The `.xci` files describe a 512 × 8 single-port memory. They do not contain the generated vendor simulation model. Read the [memory-mode note](course-notes.md) before comparing the lesson exercise with the saved project.

## File checks

```sh
python3 -B tools/verify.py
python3 -B tools/check_course.py
```

The first command checks archive hashes and links. The second checks the vectors and IP settings, and performs limited RTL structure checks if Icarus Verilog is installed. It does not run the filter simulation.
