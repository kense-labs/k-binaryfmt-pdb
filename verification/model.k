import std;
import binaryfmt_pdb from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let bss = [512, 1024, 4096];
    let sb = [0, 3, 4];
    let sbytes = [0, 16, 1024, 2048];
    for bi in 0..3 {
        let bs = bss[bi];
        for si in 0..3 {
            let st = sb[si];
            for li in 0..4 {
                let sb_len = sbytes[li];
                let need = if sb_len > 0 && bs > 0 { (sb_len + bs - 1) / bs } else { 0 };
                let exp = (bs == 1024 || bs == 4096) && sb_len > 0 && st + need <= 4;
                let r = binaryfmt_pdb::load_symbols(bs, 4, st, sb_len);
                let post = if exp { r.rc == 0 && r.stream_blocks == need && r.symbol_count == sb_len / 16 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
