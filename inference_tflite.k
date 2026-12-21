namespace inference_tflite;

import std;
import .internal.inference_tflite_core;

struct EdgeOutput {
    ok:        bool = false,
    rc:        i64  = 0,
    raw_acc:   i64  = 0,
    q_out:     i64  = 0,
    saturated: bool = false,
}

inline fn tflite_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid shift (0..16) or tensor shape"; }
    return "input or weight outside INT8 [-128, 127]";
}

inline fn invoke_engine(x: const i64[:], w: const i64[:], bias: i64, shift: i64) -> EdgeOutput {
    if shift < 0 || shift > 16 || x.len < 1 || w.len != x.len {
        return EdgeOutput { ok: false, rc: 1, .. };
    }
    var acc = bias;
    for i in 0..x.len {
        if x[i] < -128 || x[i] > 127 || w[i] < -128 || w[i] > 127 {
            return EdgeOutput { ok: false, rc: 2, .. };
        }
        acc += x[i] * w[i];
    }
    let shifted = acc >> shift;
    let clamped = inference_tflite_core::clamp_i8(shifted);
    return EdgeOutput { ok: true, rc: 0, raw_acc: acc, q_out: clamped, saturated: clamped != shifted };
}
