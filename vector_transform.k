namespace vector_transform;

import std;
import .internal.vector_transform_core;

struct Affine2D {
    a:                  i64  = 1000,
    b:                  i64  = 0,
    c:                  i64  = 0,
    d:                  i64  = 1000,
    tx:                 i64  = 0,
    ty:                 i64  = 0,
    require_invertible: bool = true,
}

struct Point2D {
    ok:  bool = false,
    rc:  i64  = 0,
    x:   i64  = 0,
    y:   i64  = 0,
    det: i64  = 0,
}

inline fn transform_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "singular_affine_matrix"; }
    return "unknown_error";
}

inline fn transform_point(req: Affine2D&, px: i64, py: i64) -> Point2D {
    let det = vector_transform_core::det_milli2(req.a, req.b, req.c, req.d);
    if req.require_invertible && det == 0 {
        return Point2D { ok: false, rc: 1, .. };
    }
    let nx = (req.a * px + req.b * py) / 1000 + req.tx;
    let ny = (req.c * px + req.d * py) / 1000 + req.ty;
    return Point2D { ok: true, rc: 0, x: nx, y: ny, det: det };
}
