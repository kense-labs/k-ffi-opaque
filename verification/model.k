import std;
import ffi_opaque from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pre in 0..3 {
        for tag in 0..4 {
            for dtor in 0..2 {
                var reg = ffi_opaque::OpaqueRegistry { cap: 2, .. };
                if pre >= 1 { let _ = ffi_opaque::register_type(reg, 1, 10); }
                if pre >= 2 { let _ = ffi_opaque::register_type(reg, 2, 20); }
                let dup = (pre >= 1 && tag == 1) || (pre >= 2 && tag == 2);
                let exp = tag > 0 && dtor > 0 && !dup && pre < 2;
                let r = ffi_opaque::register_type(reg, tag, dtor);
                let post = if exp {
                    r.rc == 0 && r.type_id == pre && reg.count == pre + 1
                } else {
                    r.rc > 0 && reg.count == pre
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
