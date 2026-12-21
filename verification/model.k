import std;
import id_entropy from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 35 { var out: u8[32] = [42; 32]; let n = i - 1; let ok = id_entropy::fill_random(out, n); var good = true;
        for j in 32 { if (!ok || j >= n) && out[j] != 42 { good = false; } }
        law(i, i > 0 && i < 34, ok, good); }
    var u64v: u64 = 0;
    var u32v: u32 = 0;
    var rv: u64 = 99;
    let ok_u = id_entropy::random_u64(u64v) && id_entropy::random_u32(u32v);
    let ok_r = !id_entropy::random_range(0, rv) && id_entropy::random_range(100, rv) && rv < 100;
    var hx: u8[>..] = [];
    let ok_h = id_entropy::fill_hex(hx, 8) && hx.len == 16;
    var m1: u8[4] = [10, 20, 30, 40];
    var m2: u8[4] = [10, 20, 30, 40];
    let ok_x = id_entropy::xor_mix(m1, m2) && m1[0] == 0 && m1[3] == 0;
    law(35, true, ok_u && ok_r && ok_h && ok_x, true);
}
