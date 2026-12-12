import std;
import id_entropy from "..";

fn main() {
    var a: u8[32] = [0; 32]; var b: u8[32] = [0; 32];
    id_entropy::test_sequence(a, 42); id_entropy::test_sequence(b, 42); assert(a[..] == b[..]);
    assert(id_entropy::fill_random(a, 32) && id_entropy::fill_random(b, 32) && a[..] != b[..]);
    print("E2E OK");
}
