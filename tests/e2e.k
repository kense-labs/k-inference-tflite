import std;
import inference_tflite from "..";

fn main() {
    let x = [10, 20];
    let w = [4, 2];
    let r = inference_tflite::invoke_engine(x[..], w[..], 0, 1);
    assert(r.ok && r.raw_acc == 80 && r.q_out == 40 && !r.saturated);

    let sat = inference_tflite::invoke_engine(x[..], w[..], 500, 0);
    assert(sat.ok && sat.q_out == 127 && sat.saturated);

    let oob = [200, 1];
    let bad = inference_tflite::invoke_engine(oob[..], w[..], 0, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(inference_tflite::tflite_diagnostic(bad.rc) == "input or weight outside INT8 [-128, 127]");

    let b1 = inference_tflite::invoke_engine(x[..], w[..], 0, 20);
    assert(!b1.ok && b1.rc == 1);
    assert(inference_tflite::tflite_diagnostic(0) == "ok");
    assert(inference_tflite::tflite_diagnostic(1) == "invalid shift (0..16) or tensor shape");
    print("E2E OK");
}
