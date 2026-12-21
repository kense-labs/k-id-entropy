namespace id_entropy;

import std;
import os;

fn entropy_diagnostic(size: i64, count: i64) -> const u8[:] { if count < 0 || count > size { return "invalid length"; } return ""; }
inline fn fill_random(out: u8[:], count: i64) -> bool {
    if entropy_diagnostic(out.len, count).len != 0 { return false; }
    if count == 0 { return true; }
    var tmp: u8[>..] = []; tmp.resize(count, 0);
    if !random_bytes(tmp) { return false; }
    let n = if count < out.len { count } else { out.len };
    let m = if n < tmp.len { n } else { tmp.len };
    for i in m { out[i] = tmp[i]; } return true;
}
inline fn test_sequence(out: u8[:], seed: u64) {
    var state = seed;
    for i in out.len { state ^= state << 13; state ^= state >> 7; state ^= state << 17; out[i] = state as! u8; }
}
