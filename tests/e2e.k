import std;
import binaryfmt_pdb from "..";

fn main() {
    let r = binaryfmt_pdb::load_symbols(4096, 8, 2, 4096);
    assert(r.ok && r.stream_blocks == 1 && r.symbol_count == 256);

    let bad_bs = binaryfmt_pdb::load_symbols(512, 8, 2, 512);
    assert(!bad_bs.ok && bad_bs.rc == 1);
    assert(binaryfmt_pdb::pdb_diagnostic(bad_bs.rc) == "invalid PDB MSF block size or header");

    assert(!binaryfmt_pdb::load_symbols(4096, 4, 3, 8192).ok);
    assert(binaryfmt_pdb::pdb_diagnostic(99) == "PDB symbol stream exceeds MSF file blocks");
    let unal = binaryfmt_pdb::load_symbols(4096, 8, 0, 10);
    assert(!unal.ok && unal.rc == 2);
    print("E2E OK");
}
