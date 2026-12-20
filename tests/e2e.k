import std;
import binaryfmt_pdb from "..";

fn main() {
    let r = binaryfmt_pdb::load_symbols(4096, 8, 2, 4096);
    assert(r.ok && r.stream_blocks == 1 && r.symbol_count == 256);

    let bad_bs = binaryfmt_pdb::load_symbols(512, 8, 2, 512);
    assert(!bad_bs.ok && bad_bs.rc == 1);
    assert(binaryfmt_pdb::pdb_diagnostic(bad_bs.rc) == "invalid PDB MSF block size or header");

    assert(!binaryfmt_pdb::load_symbols(4096, 4, 3, 8192).ok);
    print("E2E OK");
}
