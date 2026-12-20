import std;
import ecosystem_checksums from "..";

fn main() {
    let e: const i64[2] = [111, 222];
    let a: const i64[2] = [111, 222];
    let r = ecosystem_checksums::verify_files(e[..], a[..], 2);
    assert(r.ok && r.verified_files == 2 && r.mismatched_files == 0);

    let bad_a: const i64[2] = [111, 999];
    let rb = ecosystem_checksums::verify_files(e[..], bad_a[..], 2);
    assert(!rb.ok && rb.rc == 2 && rb.mismatched_files == 1);
    assert(ecosystem_checksums::checksums_diagnostic(rb.rc) == "artifact_checksum_mismatch");

    let e1 = ecosystem_checksums::verify_files(e[..], a[..], 0);
    assert(!e1.ok && e1.rc == 1);
    assert(ecosystem_checksums::checksums_diagnostic(0) == "ok");
    assert(ecosystem_checksums::checksums_diagnostic(1) == "empty_or_invalid_checksum_manifest");
    print("E2E OK");
}
