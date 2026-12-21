namespace ffi_opaque_core;

import std;

inline fn has_tag(tags: const i64[:], count: i64, tag: i64) -> bool {
    for i in 0..count {
        if tags[(i) & 7] == tag { return true; }
    }
    return false;
}
