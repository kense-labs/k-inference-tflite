namespace inference_tflite_core;

import std;

inline fn clamp_i8(v: i64) -> i64 {
    if v > 127 { return 127; }
    if v < -128 { return -128; }
    return v;
}
