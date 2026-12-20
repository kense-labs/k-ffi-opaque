import std;
import ffi_opaque from "..";

fn main() {
    var reg = ffi_opaque::OpaqueRegistry { cap: 2, .. };
    let t1 = ffi_opaque::register_type(reg, 1001, 5);
    assert(t1.ok && t1.type_id == 0);
    let dup = ffi_opaque::register_type(reg, 1001, 6);
    assert(!dup.ok && dup.rc == 2);
    assert(ffi_opaque::opaque_diagnostic(dup.rc) == "opaque type tag already registered");

    let t2 = ffi_opaque::register_type(reg, 1002, 7);
    assert(t2.ok && t2.type_id == 1);
    let full = ffi_opaque::register_type(reg, 1003, 8);
    assert(!full.ok && full.rc == 3);
    assert(ffi_opaque::opaque_diagnostic(99) == "opaque type registry full");
    let e1 = ffi_opaque::register_type(reg, 0, 5);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
