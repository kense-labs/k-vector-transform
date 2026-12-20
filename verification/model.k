import std;
import vector_transform from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ds: i64[3] = [-1000, 0, 1000];
    for di in 0..3 {
        for req_inv in 0..2 {
            for tx in 0..2 {
                let d = ds[di];
                var m = vector_transform::Affine2D { a: 1000, b: 0, c: 0, d: d, tx: tx * 5, ty: 0, require_invertible: req_inv == 1 };
                let res = vector_transform::transform_point(m, 4, 2);
                let exp = (req_inv == 0) || (d != 0);
                let post = if exp {
                    res.rc == 0 && res.x == 4 + tx * 5 && res.det == 1000 * d
                } else {
                    res.rc > 0 && res.x == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
