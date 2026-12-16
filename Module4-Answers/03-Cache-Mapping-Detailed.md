# Module 4: Cache Memory and Mapping Functions (asked in every paper)

All address fields and mappings below were calculated by a program for the textbook case.

---

## 4.16 Cache memory

### Definition
**Cache memory** is a **small, very fast memory placed between the processor and the main memory.** It holds a **copy of the recently used instructions and data**, so that the processor usually does not have to wait for the slow main memory.

### Points
1. Cache is made of **SRAM**, main memory of **DRAM**. Main memory access takes about **10 times** longer than cache access.
2. The cache works because of **locality of reference**:
   - **Temporal locality:** an item used now will be **used again soon** (loops).
   - **Spatial locality:** items **near** the one used will be used soon (sequential instructions, arrays).
3. Data moves between memory and cache in **blocks (cache lines)** of several words, not single words.
4. **Cache hit:** the word the processor wants is **in the cache**. It is read in one cache access time.
5. **Cache miss:** the word is **not in the cache**. The **block** containing it is read from main memory into the cache.
6. **Hit rate** = hits divided by total accesses. A high hit rate gives the speed of the cache with the size of the main memory.
7. The **mapping function** decides **which cache block** holds a given main memory block. The **replacement algorithm** decides **which block to remove** when the cache is full.
8. Because the processor does not know where a block is, every cache block stores a **tag**, which tells **which memory block** it holds.

### Positions
```
   Processor ---- Cache ---- Main memory ---- Disk
     (fast, small)                (slow, large)
```

*In short:* **Small fast memory between processor and main memory. Works by locality. Mapping decides where a block goes.**

---

## 4.17 Mapping functions

### The example used in the textbook
- Main memory = **64 K words**, so the address is **16 bits**.
- **Block size = 16 words**, so **word field = 4 bits**.
- Number of memory blocks = 65536 / 16 = **4096 blocks**.
- Cache has **128 blocks** (2048 words).

### 1. Direct mapping
**Rule:** memory block **j** goes to cache block **(j mod 128)**. Each memory block has **exactly one** possible place.
- Blocks **0, 128, 256, ... 3968** (32 blocks) all share **cache block 0**.
- Blocks 1, 129, 257, ... share cache block 1, and so on.

**Address fields (16 bits):**
```
 | TAG   | BLOCK  | WORD  |
 |  5    |   7    |   4   |
```
- **WORD (4 bits)** selects one of the 16 words in the block.
- **BLOCK (7 bits)** selects the **cache block** (2^7 = 128).
- **TAG (5 bits)** tells **which of the 32 memory blocks** that share this cache block is present now (2^5 = 32).

**Working:**
1. Use the BLOCK field to find the cache block.
2. **Compare the TAG** of the address with the tag stored there.
3. **Match (and valid bit = 1):** hit, read the word using the WORD field.
4. **No match:** miss. The block is read from memory and **overwrites** the old block.

**Example (verified):** address 0010 1010 0110 1100 = 0x2A6C.
TAG = 00101, BLOCK = 0100110 (block 38), WORD = 1100 (word 12). The memory block number is 678 and 678 mod 128 = 38, which matches.

| Merits | Demerits |
|---|---|
| **Simple**, only **one comparator** | **Not flexible**: blocks that share a cache block keep replacing each other even if other cache blocks are empty (**contention**) |
| **No replacement algorithm** needed | Low hit rate when two active blocks map to the same place |
| Cheap and fast | |

### 2. Associative mapping (fully associative)
**Rule:** a memory block can be placed in **any cache block**. Most flexible.

**Address fields (16 bits):**
```
 | TAG    | WORD  |
 |  12    |   4   |
```
- The **12 bit TAG** is the memory block number (2^12 = 4096).
- The **tag of the address is compared with the tags of all 128 cache blocks at the same time.** If one matches, it is a hit.

| Merits | Demerits |
|---|---|
| **Most flexible**, a new block can replace **any** block, so the best hit rate | **Costly**: 128 comparators (a search of all tags in parallel) |
| No contention | Needs a **replacement algorithm** (LRU and so on) |
| | Tag is long (12 bits) so more tag memory |

### 3. Set associative mapping
**Rule:** a **combination of direct and associative**. The cache blocks are grouped into **sets**. A memory block maps to **one set** (direct), but can go into **any block of that set** (associative).

**Example: 2 way set associative** (2 blocks in each set): 128 / 2 = **64 sets**.
Memory block **j** goes to set **(j mod 64)**. Blocks 0, 64, 128, ... all map to set 0 and can use either of its two blocks.

**Address fields (16 bits):**
```
 | TAG   | SET   | WORD  |
 |  6    |   6   |   4   |
```
- **SET (6 bits)** selects the set (2^6 = 64).
- **TAG (6 bits)** is compared with the tags of the **two blocks in that set only**.
- A cache with **k blocks per set** is a **k way set associative cache**. With 4 blocks per set: 32 sets, SET = 5 bits, TAG = 7 bits.

| Merits | Demerits |
|---|---|
| **Contention of direct mapping is reduced** (few choices of place) | More hardware than direct mapping |
| **Hardware cost is far lower** than fully associative (only k comparators) | Needs a replacement algorithm inside the set |
| Good hit rate | |

### Comparison
| Feature | Direct | Associative | Set associative |
|---|---|---|---|
| Place for a block | **1** | **any** | **any block in one set** |
| Tag bits (example) | 5 | **12** | 6 |
| Comparators | **1** | **128** | **k (2)** |
| Flexibility | low | **highest** | medium |
| Replacement algorithm | **not needed** | needed | needed |
| Cost | **lowest** | highest | medium |
| Hit rate | lowest | **highest** | high |

### Valid bit and dirty bit
- Every cache block has a **valid bit**. It is **0 when the power is switched on** (the block holds no real data) and becomes **1 when a block is loaded from memory**.
- If a **DMA transfer or another source changes main memory**, the valid bit of the **copy in the cache is cleared** so the stale data is not used.
- A **dirty (modified) bit** marks a block that has been **written** in the cache but not yet in memory (write back).
- If the processor and DMA use different copies of the same data, it is called the **cache coherence problem**.

*In short:* **Direct: one place, 5-7-4. Associative: any place, 12-4. Set associative: one set, any block in it, 6-6-4.**

---

## 4.18 Replacement algorithms and write policies

### Replacement (when the cache is full and a new block comes)
| Algorithm | Rule |
|---|---|
| **LRU (least recently used)** | remove the block **unused for the longest time** (good, because of locality) |
| **FIFO** | remove the **oldest** block |
| **Random** | remove **any** block |
| **LFU** | remove the **least frequently used** block |

Direct mapping needs **none**.

### Write policy (when the processor writes)
| Write through | Write back |
|---|---|
| **Cache and memory are updated together** | **Only the cache** is updated, block marked **dirty** |
| Memory always has the **correct** value | Memory is updated **when the block is replaced** |
| **More memory traffic** | **Less memory traffic** |
| Simple | Needs the dirty bit |

### Write miss and read miss
- **Read miss:** the block is loaded from memory. In **load through (early restart)** the **required word is sent to the processor as soon as it arrives**, without waiting for the whole block.
- **Write miss with write through:** the word is written **directly to main memory**.
- **Write miss with write back:** the block is **first brought into the cache**, then the word is **overwritten** in the cache.

*In short:* **LRU removes the oldest unused block. Write through updates both, write back updates cache and marks dirty.**
