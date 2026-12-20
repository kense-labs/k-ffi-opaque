namespace ffi_opaque_core;

import std;

fn has_tag(tags: const i64[:], count: i64, tag: i64) -> bool {
    for i in 0..count {
        if tags[i] == tag { return true; }
    }
    return false;
}
