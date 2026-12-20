import std;
import vector_transform from "..";

fn main() {
    var m = vector_transform::Affine2D { a: 2000, b: 0, c: 0, d: 2000, tx: 10, ty: -5, require_invertible: true };
    let r = vector_transform::transform_point(m, 3, 4);
    assert(r.ok && r.x == 16 && r.y == 3 && r.det == 4000000);

    var sing = vector_transform::Affine2D { a: 1000, b: 1000, c: 1000, d: 1000, tx: 0, ty: 0, require_invertible: true };
    let e = vector_transform::transform_point(sing, 2, 2);
    assert(!e.ok && e.rc == 1);
    assert(vector_transform::transform_diagnostic(e.rc) == "singular_affine_matrix");

    var allow = vector_transform::Affine2D { a: 1000, b: 0, c: 0, d: 0, tx: 5, ty: 5, require_invertible: false };
    let r2 = vector_transform::transform_point(allow, 2, 9);
    assert(r2.ok && r2.x == 7 && r2.y == 5 && r2.det == 0);
    assert(vector_transform::transform_diagnostic(0) == "ok");
    assert(vector_transform::transform_diagnostic(1) == "singular_affine_matrix");
    assert(vector_transform::transform_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
