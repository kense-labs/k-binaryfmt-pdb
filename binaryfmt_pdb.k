namespace binaryfmt_pdb;

import std;
import .internal.binaryfmt_pdb_core;

struct PdbSymbols {
    ok:            bool = false,
    rc:            i64  = 0,
    stream_blocks: i64  = 0,
    symbol_count:  i64  = 0,
}

inline fn pdb_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid PDB MSF block size or header"; }
    return "PDB symbol stream exceeds MSF file blocks";
}

inline fn load_symbols(block_size: i64, num_blocks: i64, stream_start_blk: i64, stream_bytes: i64) -> PdbSymbols {
    if !binaryfmt_pdb_core::valid_block_size(block_size) || num_blocks <= 0 {
        return PdbSymbols { ok: false, rc: 1, .. };
    }
    if stream_start_blk < 0 || stream_bytes <= 0 || stream_bytes % 16 != 0 {
        return PdbSymbols { ok: false, rc: 2, .. };
    }
    let need_blks = (stream_bytes + block_size - 1) / block_size;
    if stream_start_blk + need_blks > num_blocks {
        return PdbSymbols { ok: false, rc: 2, .. };
    }
    return PdbSymbols { ok: true, rc: 0, stream_blocks: need_blks, symbol_count: stream_bytes / 16 };
}
