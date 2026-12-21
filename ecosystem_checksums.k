namespace ecosystem_checksums;

import std;
import .internal.ecosystem_checksums_core;

struct ChecksumReport {
    ok:               bool = false,
    rc:               i64  = 0,
    verified_files:   i64  = 0,
    mismatched_files: i64  = 0,
}

inline fn checksums_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_or_invalid_checksum_manifest"; }
    return "artifact_checksum_mismatch";
}

inline fn verify_files(expected: const i64[:], actual: const i64[:], n: i64) -> ChecksumReport {
    if n <= 0 || n > expected.len || n > actual.len || !ecosystem_checksums_core::all_positive(expected, n) {
        return ChecksumReport { ok: false, rc: 1, .. };
    }
    var mismatched: i64 = 0;
    for i in 0..n {
        if expected[i] != actual[i] { mismatched += 1; }
    }
    if mismatched > 0 {
        return ChecksumReport { ok: false, rc: 2, verified_files: n - mismatched, mismatched_files: mismatched };
    }
    return ChecksumReport { ok: true, rc: 0, verified_files: n, mismatched_files: 0 };
}
