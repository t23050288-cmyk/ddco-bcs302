# 4. Input/Output Organization and the Memory System

Covers: "Accessing I/O devices, memory mapped I/O, I/O interface, program controlled I/O", "Interrupts: hardware, enabling and disabling, handling multiple devices, priority, daisy chain, vectored interrupts, nesting, exceptions", "DMA", "Bus arbitration", "Memory system: hierarchy, SRAM, DRAM, ROM, speed, size, cost, locality", "Cache memory and mapping functions, replacement, write policy, performance", "Interleaving and virtual memory".

---

## 4.1 Accessing I/O devices

Every I/O device has **data registers** and **status/control registers**. The processor talks to them in one of two ways:

1. **Memory-mapped I/O:** device registers are given memory addresses, so ordinary LOAD and STORE instructions work. Simple and flexible, but it uses up address space.
2. **Isolated (port-mapped) I/O:** a separate address space and special IN/OUT instructions. It keeps memory space free but needs extra instructions.

### I/O interface

An **interface circuit** sits between the bus and the device. It contains:
- **Data register (DATAIN / DATAOUT)** to hold one item of data,
- **Status register** with flags such as **SIN** (serial input ready) and **SOUT** (output buffer empty),
- **Control logic** and interrupt request lines (KIRQ for keyboard, DIRQ for display).

### Program-controlled I/O (polling)

The processor keeps reading the status flag in a loop. No interrupt hardware is needed, but the processor wastes time waiting.

**Reading a character (correct version):**
```
WAITK  TestBit  #0, STATUS      ; test the SIN flag
       Branch = 0 WAITK         ; loop while SIN = 0 (no character yet)
       Move     DATAIN, R0      ; read the character
```
**Writing a character (correct version):**
```
WAITD  TestBit  #0, STATUS      ; test the SOUT flag
       Branch = 0 WAITD         ; loop while SOUT = 0 (buffer still full)
       Move     R0, DATAOUT     ; buffer is empty, send the character
```

**Important correction to the college notes:** the notes say "if SOUT is 1 (no character in DATAOUT) move back to WAITK, and when SOUT is 0 send the data". That is the wrong way round. **SOUT = 1 means the DATAOUT buffer is empty and ready**, so the loop must wait while SOUT = 0 and send when SOUT = 1. SIN works the same way: SIN = 1 means a character has arrived.

---

## 4.2 Interrupts

An **interrupt** is a request from a device (or from software) that makes the processor stop the current program and run a service routine.

**Hardware interrupt sequence:**
1. The device raises **INTR**.
2. The processor finishes the current instruction.
3. It saves the **PC and the status flags** on the stack.
4. It jumps to the **interrupt service routine (ISR)** address.
5. The ISR services the device, then returns with an **RTI** instruction that restores the saved state.

**Enabling and disabling interrupts:** the processor has an **interrupt enable flip-flop**. While it is 0 the processor ignores INTR. This is used inside the ISR so the routine is not interrupted again immediately.

### Handling multiple devices

When several devices share one INTR line, the processor must find out which one asked.

1. **Polling:** after the interrupt, the ISR tests each device's status register in a fixed order. The first device found requesting is served. Simple but slow.
2. **Daisy chain:** the **INTA (interrupt acknowledge)** signal is passed from device to device. A device that wants service **blocks INTA** from going further, so the nearest device wins. Priority depends on the physical position on the chain.
3. **Independent request / priority encoder:** each device has its own request line, and a priority encoder gives the processor the code of the highest-priority request. Fast, but needs more wires.
4. **Vectored interrupts:** the device sends a **vector** (an identification code), and the processor uses it to jump straight to the correct ISR. No polling needed.

**Nesting:** a high-priority interrupt can interrupt a low-priority ISR. This is done by assigning priorities and allowing interrupts inside the ISR.

**Exceptions:** interrupts caused by the running program rather than by a device, for example divide by zero, an illegal opcode, a page fault, or a privileged instruction used in user mode.

---

## 4.3 DMA (Direct Memory Access)

Without DMA, every word moves through the processor. With DMA, a **DMA controller** moves a whole block of data between memory and a device directly.

**Working:**
1. The processor programs the DMA controller: start address, word count, direction.
2. The DMA controller sends a **bus request (BR)**.
3. When the processor finishes its current bus cycle it sends **bus grant (BG)**.
4. The DMA controller takes the bus and transfers the block, one word at a time.
5. It raises an interrupt when finished.

**Cycle stealing:** the DMA controller takes one bus cycle at a time, so the processor slows down slightly but does not stop.

**Burst mode:** the DMA controller keeps the bus for the whole block. Faster, but the processor is blocked.

**Advantages:** much faster block transfers, the processor is free for other work, no program overhead per word.

---

## 4.4 Bus arbitration

When several masters (processor, DMA controller) want the bus, arbitration decides who gets it.

- **Daisy chain arbitration:** the grant signal passes through the masters in a chain; the first one that wants it takes it.
- **Polling arbitration:** the arbiter asks each master in turn with an address.
- **Independent request arbitration:** each master has its own request/grant pair; the arbiter uses a priority encoder.

---

## 4.5 The memory system

### Memory hierarchy (top to bottom)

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

### Types of memory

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

## 4.6 Cache memory

Cache is a small fast memory between the processor and main memory. It holds recently used blocks. A **cache hit** means the data is found; a **miss** means it must be fetched from memory.

### Mapping functions

**1. Direct mapping:** each block has exactly one place in cache.
```
main memory address = | TAG | BLOCK (index) | WORD (offset) |
```

**2. Fully associative:** a block can go anywhere in cache. Only tag and offset bits are needed, but every tag must be compared at once.

**3. Set associative (n-way):** cache is divided into sets of n blocks; a block goes into one set but any way inside it.

### Worked numerical (verified)

**Given:** memory 1 MB (2^20 bytes), cache 128 KB (2^17 bytes), block size 16 bytes (2^4).

- Number of blocks in memory = 2^20 / 2^4 = 2^16
- Number of cache blocks = 2^17 / 2^4 = 2^13

| Mapping | Index bits | Offset bits | Tag bits |
|---|---|---|---|
| Direct | 13 | 4 | 20 - 13 - 4 = **3** |
| 4-way set associative (2^13/4 = 2^11 sets) | 11 | 4 | 20 - 11 - 4 = **5** |
| Fully associative | 0 | 4 | 20 - 4 = **16** |

**Write the rule:** tag bits = total address bits - index bits - offset bits, and offset bits = log2(block size).

### Replacement policies

- **LRU (least recently used):** replace the block not used for the longest time. Best hit rate, more hardware.
- **FIFO:** replace the block that has been in cache longest. Simple.
- **Random:** replace any block. Cheapest, works surprisingly well.
- **LFU:** replace the least frequently used block.

Direct mapping needs **no** replacement policy, because there is only one possible place.

### Write policies

- **Write-through:** write to cache and memory together. Memory is always up to date, but every write costs a memory access.
- **Write-back:** write only to cache and mark the block **dirty**; write to memory when the block is replaced. Fewer memory writes, but memory can be out of date.

### Cache performance

```
Average access time = h x Tc + (1 - h) x Tm
```
where h = hit rate, Tc = cache access time, Tm = memory access time on a miss.

**Worked example:** Tc = 10 ns, Tm = 100 ns, hit rate 90 percent.
Average = 0.9 x 10 + 0.1 x 100 = 9 + 10 = **19 ns**.
With a hit rate of 99 percent: 0.99 x 10 + 0.01 x 100 = 9.9 + 1 = **10.9 ns**.

**Hit rate** = hits / total accesses. **Miss penalty** = the extra time needed to bring the block from memory.

### Interleaving

**Memory interleaving** splits memory into banks so several words can be read in parallel. In **n-way interleaving**, consecutive addresses go to different banks, so a block fetch can read n words at once. This reduces the miss penalty.

---

## 4.7 Virtual memory (short note)

Virtual memory gives each program a large **virtual address space** while the real memory is small. Addresses are translated by the **MMU** using a **page table**; the translation result is kept in the **TLB** for speed. A page not in memory causes a **page fault**, and the page is loaded from disk.

**Advantages:** programs larger than memory can run, memory is protected between programs, and programs do not need to know where they are loaded.

---

## 4.8 Quick revision lines

- **Memory-mapped I/O:** device registers look like memory, so LOAD and STORE work.
- **Polling:** processor waits in a loop. **Interrupt:** device tells the processor.
- **SOUT = 1** means the output buffer is empty and ready. **SIN = 1** means input has arrived.
- **Daisy chain:** INTA passes device to device; the first requester wins.
- **Vectored interrupt:** the device supplies the vector, so no polling.
- **DMA:** block transfer without the processor; cycle stealing takes one bus cycle at a time.
- **SRAM** is fast and needs no refresh (cache); **DRAM** is dense, cheap and needs refresh (main memory).
- **Direct mapping:** one place per block, tag = address - index - offset.
- **LRU** replaces the least recently used block.
- **Write-through** keeps memory correct; **write-back** is faster but needs a dirty bit.
