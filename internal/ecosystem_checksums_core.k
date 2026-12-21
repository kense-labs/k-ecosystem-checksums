namespace ecosystem_checksums_core;

import std;

inline fn all_positive(arr: const i64[:], n: i64) -> bool {
    for i in 0..n {
        if arr[i] <= 0 { return false; }
    }
    return true;
}
