namespace editor_lines;

import std;
import .internal.editor_lines_core;

struct LineLoc {
    ok:   bool = false,
    rc:   i64  = 0,
    line: i64  = 0,
    col:  i64  = 0,
}

inline fn lines_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "offset_out_of_bounds"; }
    return "unknown_error";
}

inline fn locate_line(text: const u8[:], offset: i64) -> LineLoc {
    if offset < 0 || offset > text.len {
        return LineLoc { ok: false, rc: 1, .. };
    }
    var ln: i64 = 0;
    var cl: i64 = 0;
    for i in 0..offset {
        if text[i] == 10 {
            ln += 1;
            cl = 0;
        } else {
            cl += 1;
        }
    }
    return LineLoc { ok: true, rc: 0, line: ln, col: cl };
}
