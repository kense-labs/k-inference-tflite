import std;
import inference_tflite from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let shifts = [-1, 0, 2, 16, 17];
    for si in 0..5 {
        let sh = shifts[si];
        for x_ok in 0..2 {
            let x = if x_ok == 1 { [10, 20] } else { [128, 20] };
            let w = [8, 8];
            let res = inference_tflite::invoke_engine(x[..], w[..], 0, sh);
            let expected = sh >= 0 && sh <= 16 && x_ok == 1;
            let post = if expected {
                res.rc == 0 && res.q_out >= -128 && res.q_out <= 127
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
