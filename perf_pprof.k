namespace perf_pprof;

import std;
import .internal.perf_pprof_core;

struct ProfileSummary {
    ok:       bool = false,
    rc:       i64  = 0,
    samples:  i64  = 0,
    total_ns: i64  = 0,
    max_ns:   i64  = 0,
}

inline fn pprof_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid pprof sampling period or insufficient samples (<3)"; }
    return "negative pprof sample duration";
}

inline fn parse_profile(period_ns: i64, values: const i64[:]) -> ProfileSummary {
    if period_ns <= 0 || values.len < 3 {
        return ProfileSummary { ok: false, rc: 1, .. };
    }
    var tot: i64 = 0;
    var mx:  i64 = 0;
    for i in 0..values.len {
        let v = values[i];
        if v < 0 {
            return ProfileSummary { ok: false, rc: 2, .. };
        }
        tot += v;
        mx = perf_pprof_core::max_of(mx, v);
    }
    return ProfileSummary { ok: true, rc: 0, samples: values.len, total_ns: tot, max_ns: mx };
}
