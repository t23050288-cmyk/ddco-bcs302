# BCS302 - Model Question Paper I (2023-24 CBCS Scheme)
## Module 4: Input/Output Organization and the Memory System

---

## Q.07 a) Draw a neat block diagram of memory hierarchy in a computer system. Discuss the variation of size, speed and cost per bit in the hierarchy. [10]

### 4.14 Memory hierarchy: effect of size, cost and speed

#### Memory hierarchy (top is fastest and smallest)
```
 Processor
   Registers
   L1 cache (primary, on the processor chip, SRAM)
   L2 cache (secondary, SRAM)
   Main memory (DRAM)
   Secondary storage (magnetic disk, flash)
```
```
 Speed and cost per bit ^   (going UP the hierarchy)
 Size                   v   (going DOWN the hierarchy)
```

#### Variation (this is the answer to "effect of size, cost and speed")
| Level | Technology | Speed | Size | Cost per bit |
|---|---|---|---|---|
| **Registers** | flip flops | **fastest** | **smallest** | **highest** |
| **L1 cache** | SRAM, on chip | very fast | small (KB) | very high |
| **L2 cache** | SRAM | fast | medium (hundreds of KB to MB) | high |
| **Main memory** | DRAM | slower, about **10 times slower than cache** | large (GB) | low |
| **Secondary memory** | magnetic disk | **very slow** | **very large (TB)** | **lowest** |

#### Points
1. **Fast memory is small and expensive. Large memory is slow and cheap.** No single technology is fast, big and cheap together.
2. So a computer uses a **hierarchy**: a small fast memory near the processor and a large slow memory behind it.
3. It works because of **locality of reference**. **Temporal:** an item used recently is used again soon. **Spatial:** items near a used item are used soon. So the active part of a program fits in the **cache**.
4. The result: the processor sees **speed close to the cache and size close to the disk, at a cost close to the disk**.
5. The cache holds **blocks (cache lines)** of memory.

*In short:* **Going down the hierarchy: bigger, slower, cheaper. Going up: smaller, faster, costlier. Locality makes it work.**

---

## Q.07 b) What is DMA bus arbitration? Explain different bus arbitration techniques. [10]

### 4.12 Direct Memory Access (DMA)

#### Definition
**DMA** transfers a **block of data between an I/O device and main memory at high speed without the processor doing each transfer.** A special circuit called the **DMA controller** does it.

#### Why
In programmed I/O or interrupt I/O the processor handles **every word**. For fast devices like a disk this wastes the processor. In DMA the processor only **starts** the transfer.

#### Registers of the DMA controller
| Register | Holds |
|---|---|
| **Starting address register** | the **memory address** where the block starts |
| **Word count register** | the **number of words** to be transferred |
| **Status and control register** | flags **Done**, **R/W**, **IE**, **IRQ** |

**Bits of the status and control register**
| Bit | Meaning |
|---|---|
| **R/W** | 1 = **read** from device to memory, 0 = write from memory to device |
| **Done** | the controller sets it to **1 when the whole block is transferred** |
| **IE (interrupt enable)** | 1 allows the controller to **interrupt the processor** at the end |
| **IRQ** | 1 means the controller **has requested an interrupt** |

#### Computer with DMA controller
```
 Processor      Main memory
     |               |
 ====+======+========+======== System bus
            |        |
     +------+---+  +-+---------+
     | Disk/DMA |  | DMA ctrl  |   Printer  Keyboard
     |controller|  +-----+-----+
     +--+----+--+        |
      Disk Disk     Network interface
```

#### Working (steps)
1. The **processor** programs the DMA controller by writing the **starting address, word count and R/W bit**, then continues other work.
2. The DMA controller **requests the bus** and when it gets it, **transfers a word** directly between the device and memory.
3. It **increments the address** and **decrements the word count** after each word.
4. When the **count reaches 0**, it sets **Done = 1** and, if **IE = 1**, **interrupts the processor** (IRQ = 1).

#### Cycle stealing and burst mode
- **Cycle stealing:** the DMA controller **steals one memory cycle** from the processor for each word, then gives the bus back. The processor is slowed only slightly. DMA requests get **higher priority** than the processor's memory requests.
- **Burst (block) mode:** the controller **keeps the bus for the entire block**. Fastest for the transfer, but the **processor is blocked meanwhile**.

*In short:* **DMA controller has address, count and status registers. Processor starts it, controller moves the block, interrupts when done.**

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

## Q.08 a) With neat sketches, explain various methods for handling multiple interrupt requests raised by multiple devices. [10]

### 4.11 Handling multiple devices: vectored interrupt, nesting, simultaneous requests

#### Problems to solve
1. How does the processor **know which device** requested?
2. How does it get the **starting address of the right ISR**?
3. Can a device interrupt **while another ISR is running**?
4. What if **two devices request together**?

### 1. Polling (simplest)
The ISR **tests the status register of each device in turn** (the IRQ bit). The first one found with its request bit set is served. **Easy, but slow** when there are many devices.

### 2. Vectored interrupts
The device **sends a special code (4 to 8 bits) on the data bus** when the processor acknowledges. This code is the **address of the ISR** (or points to a table entry that holds it), called the **interrupt vector**. The processor loads it into PC at once. **Fast.**
1. The processor activates **INTA (interrupt acknowledge)**.
2. The device puts its **vector** on the bus and removes INTR.
3. The processor loads the vector into **PC** (and the new PS) and starts the ISR.

### 3. Interrupt nesting
Each device has its **own priority**. A **higher priority device may interrupt the ISR of a lower priority device**.
- The processor has a **priority level in PS**. At the start of an ISR, the processor's priority is **raised to that of the device**.
- Hence a request is accepted **only if its priority is higher** than the processor's priority, and devices of **the same or lower priority are blocked**.
- **Privileged instructions** change the priority and run only in **supervisor mode**. A user program trying it causes a **privileged exception**.

### 4. Simultaneous requests
The **priority** decides. Three arrangements:

**(a) Separate INTR and INTA line for each device (priority arbitration circuit)**
```
          +-- INTR1 <-- Device 1
 Processor|-- INTA1 --> Device 1
 priority |-- INTR2 <-- Device 2
 arbitration-- INTA2 --> Device 2
   circuit|-- INTRp <-- Device p
          +-- INTAp --> Device p
```
Each line has a different priority. The circuit grants the highest one. **Fast but needs many pins.**

**(b) Daisy chain**
```
 INTR (common line) <---+-----------+-----------+
 Processor                |           |           |
    INTA ---> [Device 1] ---> [Device 2] ---> [Device 3]
              (highest)                          (lowest)
```
- The **INTR line is common** to all devices.
- **INTA is passed from device to device in a chain.**
- A device that has **made a request keeps the INTA** and does not pass it on. A device with **no request passes INTA to the next device**.
- So the device **nearest the processor has the highest priority**. **Advantage:** only a few wires. **Disadvantage:** the farthest device may starve.

**(c) Priority groups (combination of both)**
Devices are put into **groups**. Each group has its own **INTR and INTA pair** (so the groups have different priorities), and inside a group the devices are in a **daisy chain**.
```
 Group 1 (priority 1): INTR1/INTA1 -> D -> D -> D   (daisy chain)
 Group p (priority p): INTRp/INTAp -> D -> D -> D   (daisy chain)
```

*In short:* **Vector gives ISR address. Nesting lets high priority interrupt low priority. Simultaneous requests use separate lines, daisy chain, or groups.**

---

## Q.08 b) What is cache memory? Explain the different mapping functions used in cache memory. [10]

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
