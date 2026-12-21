namespace id_entropy;

import std;
import os;

const HEX: u8[16] = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'];

inline fn entropy_diagnostic(size: i64, count: i64) -> const u8[:] {
    if count < 0 || count > size { return "invalid length"; }
    return "";
}

inline fn fill_random(out: u8[:], count: i64) -> bool {
    if count < 0 || count > out.len { return false; }
    if count == 0 { return true; }
    if count <= 64 {
        var tmp: u8[64] = [0; 64];
        if !random_bytes(tmp[..count]) { return false; }
        for i in count { out[i] = tmp[i]; }
        return true;
    }
    var tmp: u8[>..] = [];
    tmp.resize(count, 0);
    if !random_bytes(tmp) { return false; }
    for i in count { out[i] = tmp[i]; }
    return true;
}

inline fn random_u64(out: u64&) -> bool {
    var b: u8[8] = [0; 8];
    if !random_bytes(b) { return false; }
    var v: u64 = 0;
    for i in 8 { v = (v << 8) | b[i]; }
    out = v;
    return true;
}

inline fn random_u32(out: u32&) -> bool {
    var b: u8[4] = [0; 4];
    if !random_bytes(b) { return false; }
    var v: u32 = 0;
    for i in 4 { v = (v << 8) | b[i]; }
    out = v;
    return true;
}

inline fn random_range(bound: u64, out: u64&) -> bool {
    if bound == 0 { return false; }
    if bound == 1 { out = 0; return true; }
    let limit = (0 - bound) % bound;
    var v: u64 = 0;
    for _ in 64 {
        if !random_u64(v) { return false; }
        if v >= limit {
            out = v % bound;
            return true;
        }
    }
    return false;
}

inline fn fill_hex(out: u8[>..]&, byte_count: i64) -> bool {
    if byte_count < 0 { return false; }
    if byte_count == 0 { return true; }
    var chunk: u8[64] = [0; 64];
    var hex: u8[128] = [0; 128];
    var rem = byte_count;
    while rem > 0 {
        let take = if rem > 64 { 64 } else { rem };
        if !random_bytes(chunk[..take]) { return false; }
        for i in take {
            let b = chunk[i] as i64;
            hex[i * 2] = HEX[(b >> 4) & 15];
            hex[i * 2 + 1] = HEX[b & 15];
        }
        out.append(hex[..take * 2]);
        rem -= take;
    }
    return true;
}

inline fn xor_mix(dst: u8[:], src: const u8[:]) -> bool {
    if dst.len != src.len { return false; }
    for i in dst.len { dst[i] = dst[i] ^ src[i]; }
    return true;
}

inline fn test_sequence(out: u8[:], seed: u64) {
    var state = seed;
    for i in out.len {
        state ^= state << 13;
        state ^= state >> 7;
        state ^= state << 17;
        out[i] = state as! u8;
    }
}
