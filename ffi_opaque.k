namespace ffi_opaque;

import std;
import .internal.ffi_opaque_core;

struct OpaqueRegistry {
    cap:   i64    = 4,
    count: i64    = 0,
    tags:  i64[8] = [0; 8],
    dtors: i64[8] = [0; 8],
}

struct TypeTicket {
    ok:      bool = false,
    rc:      i64  = 0,
    type_id: i64  = -1,
    tag:     i64  = 0,
}

inline fn opaque_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid opaque type tag or destructor id"; }
    if rc == 2 { return "opaque type tag already registered"; }
    return "opaque type registry full";
}

inline fn register_type(reg: OpaqueRegistry&, tag: i64, dtor_id: i64) -> TypeTicket {
    if tag <= 0 || dtor_id <= 0 {
        return TypeTicket { ok: false, rc: 1, .. };
    }
    if ffi_opaque_core::has_tag(reg.tags[..], reg.count, tag) {
        return TypeTicket { ok: false, rc: 2, .. };
    }
    if reg.count >= reg.cap {
        return TypeTicket { ok: false, rc: 3, .. };
    }
    let id = reg.count;
    reg.tags[(id) & 7] = tag;
    reg.dtors[(id) & 7] = dtor_id;
    reg.count += 1;
    return TypeTicket { ok: true, rc: 0, type_id: id, tag: tag };
}
