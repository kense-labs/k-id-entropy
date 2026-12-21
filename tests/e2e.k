import std;
import id_entropy from "..";

fn main() {
    var a: u8[32] = [0; 32]; var b: u8[32] = [0; 32];
    id_entropy::test_sequence(a, 42); id_entropy::test_sequence(b, 42); assert(a[..] == b[..]);
    assert(id_entropy::fill_random(a, 32) && id_entropy::fill_random(b, 32) && a[..] != b[..]);

    var u64v: u64 = 0;
    assert(id_entropy::random_u64(u64v));
    var u32v: u32 = 0;
    assert(id_entropy::random_u32(u32v));
    var rv: u64 = 99;
    assert(!id_entropy::random_range(0, rv));
    assert(id_entropy::random_range(1, rv) && rv == 0);
    assert(id_entropy::random_range(100, rv) && rv < 100);

    var hx: u8[>..] = [];
    assert(!id_entropy::fill_hex(hx, -1));
    assert(id_entropy::fill_hex(hx, 16) && hx.len == 32);

    var m1: u8[4] = [1, 2, 3, 4];
    var m2: u8[4] = [5, 6, 7, 8];
    assert(id_entropy::xor_mix(m1, m2) && m1[0] == 4 && m1[3] == 12);
    assert(!id_entropy::xor_mix(m1, m2[..3]));

    print("E2E OK");
}
