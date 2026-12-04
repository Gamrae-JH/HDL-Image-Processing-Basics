# Input data

| File | Use |
| --- | --- |
| [lenna.hex](lenna.hex) | Original average-filter input: 262,144 hexadecimal bytes |
| [noise.hex](noise.hex) | Original median-filter input: 262,144 hexadecimal bytes |
| [lenna.png](lenna.png) | Image stored with the average-filter example |
| [lenna-course.png](lenna-course.png) | Image supplied with the OpenCV lesson |
| [noise.png](noise.png) | Image stored with the median-filter example |

Each vector contains one 8-bit sample per whitespace-separated token for a 512 × 512 frame. The bytes are unchanged from the teaching folder; only the extension is normalized to `.hex`.

The original testbenches expect `lenna.txt` or `noise.txt` in the simulator's working directory. Run `python3 -B tools/prepare_inputs.py` from the repository root to stage those filenames under `build/`.

These are existing course assets. No new image-to-vector conversion or image license is asserted by this archive.
