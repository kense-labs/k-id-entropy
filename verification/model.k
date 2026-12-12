import std;
import id_entropy from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 35 { var out: u8[32] = [42; 32]; let n = i - 1; let ok = id_entropy::fill_random(out, n); var good = true;
        for j in 32 { if (!ok || j >= n) && out[j] != 42 { good = false; } }
        law(i, i > 0 && i < 34, ok, good); }
}
