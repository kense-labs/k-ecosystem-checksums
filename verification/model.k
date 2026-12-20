import std;
import ecosystem_checksums from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let e0s: const i64[2] = [0, 100];
    let a0s: const i64[4] = [100, 101, 200, 100];
    let a1s: const i64[2] = [200, 201];
    for ei in 0..2 {
        for x in 0..4 {
            for y in 0..2 {
                let ex: const i64[2] = [e0s[ei], 200];
                let ac: const i64[2] = [a0s[x], a1s[y]];
                let exp = e0s[ei] > 0 && a0s[x] == e0s[ei] && a1s[y] == 200;
                let r = ecosystem_checksums::verify_files(ex[..], ac[..], 2);
                let post = if exp { r.rc == 0 && r.verified_files == 2 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
