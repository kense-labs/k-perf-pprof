import std;
import perf_pprof from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let s1 = [10];
    let s2 = [10, 20];
    let s3 = [10, 10, 100];
    let s3_bad = [10, -5, 100];
    for per in 0..2 {
        let p = per * 1000;
        for si in 0..4 {
            let r = if si == 0 {
                perf_pprof::parse_profile(p, s1[..])
            } else if si == 1 {
                perf_pprof::parse_profile(p, s2[..])
            } else if si == 2 {
                perf_pprof::parse_profile(p, s3[..])
            } else {
                perf_pprof::parse_profile(p, s3_bad[..])
            };
            let exp = p > 0 && si == 2;
            let post = if exp { r.rc == 0 && r.total_ns == 120 && r.max_ns == 100 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
    for extra in 0..8 {
        let v = [10, 10, 10 + extra * 50];
        let r = perf_pprof::parse_profile(100, v[..]);
        law(idx, true, r.ok, r.max_ns == 10 + extra * 50 && r.total_ns == 30 + extra * 50);
        idx += 1;
    }
}
