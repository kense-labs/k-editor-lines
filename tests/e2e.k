import std;
import editor_lines from "..";

fn main() {
    let r = editor_lines::locate_line("abc\ndef\ng", 6);
    assert(r.ok && r.line == 1 && r.col == 2);

    let oob = editor_lines::locate_line("abc", 5);
    assert(!oob.ok && oob.rc == 1);
    assert(editor_lines::lines_diagnostic(oob.rc) == "offset_out_of_bounds");

    let end = editor_lines::locate_line("a\nb", 3);
    assert(end.ok && end.line == 1 && end.col == 1);
    assert(editor_lines::lines_diagnostic(0) == "ok");
    assert(editor_lines::lines_diagnostic(1) == "offset_out_of_bounds");
    assert(editor_lines::lines_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
