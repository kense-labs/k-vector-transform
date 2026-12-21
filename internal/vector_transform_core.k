namespace vector_transform_core;

import std;

inline fn det_milli2(a: i64, b: i64, c: i64, d: i64) -> i64 {
    return a * d - b * c;
}
