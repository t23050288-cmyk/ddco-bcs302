# BCS302 - June/July 2024 Supplementary Exam
## Module 4: Input/Output Organization and the Memory System

---

## Q.7 a) Explain the I/O interfacing and I/O device with computers. [10]

### 4.9 Memory mapped I/O and I/O interface for an input device

#### I/O mapped I/O versus memory mapped I/O
| Memory mapped I/O | I/O mapped (isolated) I/O |
|---|---|
| I/O devices and memory share the **same address space** | memory and I/O have **separate address spaces** |
| Only **one set of read and write signals** | separate **IORD, IOWR** and **MEMRD, MEMWR** |
| **All memory instructions** (Move, Add, Compare) work on I/O | special instructions **IN and OUT** are needed |
| Some memory addresses are lost to devices | whole memory address space is available |
| Example: `Move DATAIN, R0` reads the keyboard, `Move R0, DATAOUT` writes the display | Example: `IN AL, DX` |

#### I/O interface for an input device
```
          Address bus  Data bus  Control bus
               |          |          |
        +------v----+  +--v---------+ |
        | Address   |  | Data and   | |
        | decoder   |  | status     |<+--+ Control
        +-----+-----+  | registers  |    | circuits
              |        +--+----+----+    |
              +-----------+    |         |
                              Input device
```
**Three parts of the interface**
1. **Address decoder:** decodes the address on the address bus to **recognise that this device has been selected**. Only then do the other parts become active.
2. **Control circuit:** takes the control signals (**Read or Write**) from the processor and controls the data transfer with the device.
3. **Data and status registers:** the **data register** (**DATAIN**) holds the character from the device, and the **status register** holds flags such as **SIN** that tells the processor "a new character is ready".

#### Points
1. The interface also performs **data buffering**, because a device is far slower than the processor.
2. A processor reads the **status flag** first and reads DATAIN only when the flag is 1. Reading DATAIN **clears the flag**.

*In short:* **Memory mapped I/O uses ordinary memory instructions. The interface has an address decoder, control circuit and data and status registers.**

---

## Q.7 b) What is bus arbitration? Explain types of bus arbitration. [10]

### 4.13 Bus arbitration

#### Definition
**Bus arbitration** is the process of **deciding which device becomes the bus master** when more than one wants the bus at the same time.
The device that **starts and controls the data transfer** is the **bus master**. Only one master at a time.

#### Why
The **processor and DMA controllers** may all need the bus. The next master is chosen by **priority**, and the bus is given from one master to another.

### 1. Centralized arbitration
One **central arbiter** (normally the **processor**, or a separate arbiter) decides.

**Signals**
- **BR (bus request)**: a device asks for the bus. All devices share this line (wired OR).
- **BG (bus grant)**: the processor grants the bus. **BG is passed through the devices in a daisy chain.**
- **BBSY (bus busy)**: set by the **current master** so that nobody else takes the bus.
```
                  BBSY (shared)
                  BR   (shared)
 +-----------+      |      |
 | Processor |------+------+----------+----------+
 |           |-- BG1 --> [DMA ctrl 1] -- BG2 --> [DMA ctrl 2] -- BG3 -->
 +-----------+
```
**Working**
1. A device that wants the bus **activates BR**.
2. The processor, when it finishes its current bus cycle, **activates BG1**.
3. **A device that did not ask passes BG on to the next.** A device that did ask **keeps the grant** and **does not pass it**.
4. The device that holds BG **waits until BBSY is released** (the previous master has finished), then **sets BBSY = 1** and becomes master. It then **removes BR**.
5. When finished, it **releases BBSY** and the next request can be served.

The device **nearest the processor on the BG chain has the highest priority.**

### 2. Distributed arbitration
There is **no central arbiter**. **All devices take part** and decide among themselves.
- Each device has a **4 bit identification number** (ID).
- There are **4 shared arbitration lines ARB0 to ARB3** and a **Start-Arbitration** line, all **open collector** (the line carries the **OR** of what the devices drive).

**Working**
1. A device that needs the bus **asserts Start-Arbitration** and **puts its 4 bit ID on ARB3 to ARB0**.
2. Each device **compares the value on the lines with its own ID from the most significant bit downward**. If the line has a **1 where the device drives a 0**, that device has **lost**: it stops driving that bit and all lower bits.
3. At the end the lines show the **highest ID**, and the device with that ID is the **winner**.

**Example (verified by simulation): device A has ID 5 = 0101 and device B has ID 6 = 0110**
| Bit | A drives | B drives | Line shows | Result |
|---|---|---|---|---|
| ARB3 | 0 | 0 | 0 | both continue |
| ARB2 | 1 | 1 | 1 | both continue |
| ARB1 | 0 | 1 | **1** | A sees a 1 where it drives 0, so **A loses and withdraws** |
| ARB0 | (A withdrew) | 0 | 0 | B keeps driving |

The lines settle at **0110** = 6, so **B is the winner** and becomes bus master. **The device with the larger ID always wins.**

#### Comparison
| Centralized | Distributed |
|---|---|
| One **arbiter** decides | **No arbiter**, devices decide |
| Signals **BR, BG, BBSY** | **ARB lines and Start-Arbitration** |
| Priority by **position in the chain** | priority by **ID number** |
| If the arbiter fails, all fail | more reliable |

*In short:* **Centralized: BR, BG (daisy chained), BBSY. Distributed: each device drives its 4 bit ID, the highest ID wins on the wired OR lines.**

---

## Q.8 a) What is cache memory? Explain the different types of cache mapping function. [10]

### 4.16 Cache memory

#### Definition
**Cache memory** is a **small, very fast memory placed between the processor and the main memory.** It holds a **copy of the recently used instructions and data**, so that the processor usually does not have to wait for the slow main memory.

#### Points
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

#### Positions
```
   Processor ---- Cache ---- Main memory ---- Disk
     (fast, small)                (slow, large)
```

*In short:* **Small fast memory between processor and main memory. Works by locality. Mapping decides where a block goes.**

### 4.17 Mapping functions

#### The example used in the textbook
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

#### Comparison
| Feature | Direct | Associative | Set associative |
|---|---|---|---|
| Place for a block | **1** | **any** | **any block in one set** |
| Tag bits (example) | 5 | **12** | 6 |
| Comparators | **1** | **128** | **k (2)** |
| Flexibility | low | **highest** | medium |
| Replacement algorithm | **not needed** | needed | needed |
| Cost | **lowest** | highest | medium |
| Hit rate | lowest | **highest** | high |

#### Valid bit and dirty bit
- Every cache block has a **valid bit**. It is **0 when the power is switched on** (the block holds no real data) and becomes **1 when a block is loaded from memory**.
- If a **DMA transfer or another source changes main memory**, the valid bit of the **copy in the cache is cleared** so the stale data is not used.
- A **dirty (modified) bit** marks a block that has been **written** in the cache but not yet in memory (write back).
- If the processor and DMA use different copies of the same data, it is called the **cache coherence problem**.

*In short:* **Direct: one place, 5-7-4. Associative: any place, 12-4. Set associative: one set, any block in it, 6-6-4.**

---

## Q.8 b) Explain basic concepts involved for memory structures of computers. [10]

### 4.15 Memory structure basics (June/July 2024 Supplementary Q.8 b)

#### Basic concepts
1. Memory is a collection of **storage cells**, each holds **1 bit**. Cells are grouped into **words**.
2. Each word has a **unique address**. A memory with **k address lines** can address **2^k words**.
3. **Word length** is the number of bits per word (16, 32, 64).
4. Operations: **Read (Load)** and **Write (Store)**.
5. **Memory access time:** time between the start of an operation and its completion. **Memory cycle time:** the **minimum time between two successive operations** (a little longer than access time).
6. **Random access memory (RAM):** any location is reached in the **same time**. **Sequential access** (tape) takes longer for far locations.
7. **Address space** = number of addressable locations = 2^(number of address lines). Example: 16 bit address gives 64 K locations, 32 bit address gives 4 G.
8. **Volatile** memory (RAM) loses its contents when power is off. **Non-volatile** (ROM, flash, disk) keeps it.
9. Types: **SRAM** (flip flops, fast, costly, used in cache), **DRAM** (capacitor, needs refresh, used in main memory), **ROM, PROM, EPROM, EEPROM, flash**.

#### Block diagram of a memory chip
```
 Address lines (k) ---> [ Memory ] <---> Data lines (m)
 Control: R/W , Chip select
```

*In short:* **Memory = words with addresses, read and write, access time versus cycle time, RAM versus ROM, volatile versus non volatile.**

### 4.5 The memory system

#### Memory hierarchy (top to bottom)

| Level | Speed | Size | Cost per bit |
|---|---|---|---|
| Registers | fastest | smallest | highest |
| Cache (SRAM) | very fast | small | high |
| Main memory (DRAM) | fast | medium | medium |
| Secondary storage (SSD, disk) | slow | large | low |
| Tertiary (tape, optical) | slowest | largest | lowest |

**Principle of locality** makes the hierarchy work:
- **Temporal locality:** a location used now is likely to be used again soon.
- **Spatial locality:** locations near a used location are likely to be used soon.

#### Types of memory

| Type | Full form | Key points |
|---|---|---|
| SRAM | static RAM | flip-flop cells, fast, no refresh, used in cache, expensive |
| DRAM | dynamic RAM | capacitor cells, needs **refresh**, dense and cheap, used as main memory |
| ROM | read only memory | written at manufacture, non-volatile |
| PROM | programmable ROM | written once by the user with a programmer |
| EPROM | erasable PROM | erased by **ultraviolet light** |
| EEPROM | electrically erasable PROM | erased electrically, byte by byte |
| Flash | flash memory | EEPROM-like but erased in **blocks**, used in SSDs and pen drives |

**Static vs dynamic (a common 5-mark question):** SRAM stores a bit in a flip-flop and holds it as long as power is on; DRAM stores a bit as charge on a capacitor, which leaks, so it must be **refreshed every few milliseconds**.

---
