import std;
import perf_pprof from "..";

fn main() {
    let s = [100, 100, 100, 900];
    let r = perf_pprof::parse_profile(1000, s[..]);
    assert(r.ok && r.samples == 4 && r.total_ns == 1200 && r.max_ns == 900);

    let short = [100, 100];
    let bad = perf_pprof::parse_profile(1000, short[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(perf_pprof::pprof_diagnostic(bad.rc) == "invalid pprof sampling period or insufficient samples (<3)");
    assert(perf_pprof::pprof_diagnostic(99) == "negative pprof sample duration");
    let neg = [100, -1, 100];
    let e2 = perf_pprof::parse_profile(1000, neg[..]);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
