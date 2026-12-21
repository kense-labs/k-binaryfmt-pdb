namespace binaryfmt_pdb_core;

import std;

inline fn valid_block_size(bs: i64) -> bool {
    return bs == 1024 || bs == 2048 || bs == 4096;
}
