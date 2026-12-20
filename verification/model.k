import std;
import editor_lines from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let doc: const u8[:] = "ab\ncde\nf";
    for off_i in 0..12 {
        let off = off_i - 1;
        let exp = off >= 0 && off <= doc.len;
        let r = editor_lines::locate_line(doc, off);
        var el: i64 = 0;
        var ec: i64 = 0;
        if exp {
            for j in 0..off {
                if doc[j] == 10 { el += 1; ec = 0; } else { ec += 1; }
            }
        }
        let post = if exp {
            r.rc == 0 && r.line == el && r.col == ec
        } else {
            r.rc == 1 && r.line == 0 && r.col == 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
    let doc2: const u8[:] = "\n\nx";
    for off_i in 0..6 {
        let off = off_i - 1;
        let exp = off >= 0 && off <= doc2.len;
        let r = editor_lines::locate_line(doc2, off);
        var el: i64 = 0;
        var ec: i64 = 0;
        if exp {
            for j in 0..off {
                if doc2[j] == 10 { el += 1; ec = 0; } else { ec += 1; }
            }
        }
        let post = if exp {
            r.rc == 0 && r.line == el && r.col == ec
        } else {
            r.rc == 1
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
