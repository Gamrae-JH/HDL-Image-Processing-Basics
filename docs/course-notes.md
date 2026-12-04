# Course notes

The source material spans more than one revision. These points matter when comparing a lesson, a saved project, and a software result.

## Memory mode

Lesson 11 instructs the learner to select **Read First**. Both retained project `.xci` files specify **WRITE_FIRST**. The lesson and the saved project therefore describe different behavior for a read and write to the same address.

Follow the handout when completing that exercise. When reproducing a saved project, start from its `.xci` configuration and record any changes. Check the generated memory model's latency and output registers before aligning pixels or comparing waveforms. The relevant saved settings are listed in [source-checks.json](source-checks.json).

## Arithmetic and borders

The average-filter RTL uses `(Sum1 >> 5) + (Sum1 >> 7) + (Sum1 >> 10)` for normalization. This differs from exact division by 25 and from OpenCV's output rounding. Separate numerical error from timing errors when checking the output.

The software lessons use a centered 5 × 5 kernel and zero padding. A streaming implementation also has line-buffer startup, pipeline latency, and frame/line-valid boundaries. Align these conditions before making a pixel-by-pixel comparison. A rendered output image alone is not a complete check.

## Names and dimensions

The starter testbench uses `nrst` and a 640 × 480 frame. The answer and filter examples use `rst` and 512 × 512 frames. Both reset names refer to active-low reset behavior in the supplied code.

The original HDL files and comments retain their encodings. The average and median labs reuse module names, so compile them separately.

## References from the handouts

- [NI: Digital Camera Basics](https://www.ni.com/ko-kr/support/documentation/supplemental/06/digital-camera-basics.html)
- [OpenCV 3.4.9: Image Filtering](https://docs.opencv.org/3.4.9/d4/d86/group__imgproc__filter.html)
- [OpenCV 3.4.9: Smoothing Images](https://docs.opencv.org/3.4.9/dd/d6a/tutorial_js_filtering.html)

The links are repeated here because some inline hyperlink text is not retained by the HWP-to-PDF conversion.
