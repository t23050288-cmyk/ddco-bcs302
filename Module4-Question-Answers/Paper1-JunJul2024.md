# BCS302 - June/July 2024 Exam
## Module 4: Input/Output Organization and the Memory System

---

## Q.7 a) Explain hardware interrupt, enabling/disabling of interrupts and the sequence of events in handling an interrupt request from a single device. [10]

### 4.10 Hardware interrupt, enabling and disabling interrupts, sequence of events for one device

#### Interrupt
An **interrupt** is a request from an I/O device to the processor to **suspend the running program and run a service routine** (ISR). It saves the processor from **polling** the device again and again.

#### Interrupt request line
All devices are connected to **one interrupt request line INTR** using **open collector (wired OR)** switches. When **any device closes its switch** the line goes active. Hence **INTR = INTR1 + INTR2 + ... + INTRn**.

#### Enabling and disabling interrupts
Problem: if the interrupt line stays active while the processor is in the ISR, it would be interrupted again and again and loop for ever.
Three ways to avoid this:
1. **The processor ignores interrupts until the first instruction of the ISR is executed**, and the first instruction is **Interrupt-disable**.
2. The processor **automatically disables interrupts** before it starts the ISR (it clears the **IE bit** in the processor status register PS and saves PS on the stack).
3. **Edge triggered** interrupt line: the processor responds only to the **leading edge** of the signal, so a line that stays active causes only one interrupt.

#### Sequence of events for one device
1. The device **raises an interrupt request**.
2. The processor **finishes the current instruction** and **interrupts the program**.
3. The processor **saves the return address (PC) and status register**, and **disables interrupts** (by clearing the interrupt-enable bit in PS).
4. The processor **acknowledges** the request and the device **removes its request**.
5. The **interrupt service routine** runs and does the work (for example reads the character).
6. At the end, the processor **restores PC and PS** (return from interrupt), which **re-enables interrupts**, and the **interrupted program resumes**.

#### Interrupt latency
The **delay between the request and the start of the ISR**. It should be kept **small**.

*In short:* **Device raises INTR, processor finishes the instruction, saves PC and PS, disables interrupts, runs the ISR, restores and resumes.**

---

## Q.7 b) Explain memory mapped I/O and I/O interface for an input device with a diagram. [10]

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

## Q.8 a) Describe DMA with its register and controllers. [10]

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

---

## Q.8 b) Explain the effect of size, cost and speed in memory hierarchy. [10]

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
