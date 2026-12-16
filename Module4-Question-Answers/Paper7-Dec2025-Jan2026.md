# BCS302 - Dec 2025/Jan 2026 Exam
## Module 4: Input/Output Organization and the Memory System

---

## Q.7 a) Explain memory mapped I/O and I/O interface for an input device with a diagram. [10]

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

## Q.7 b) Explain DMA with a neat diagram. [10]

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

## Q.8 a) Explain how to handle interrupt from multiple devices using daisy chain and priority scheme. [10]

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

## Q.8 b) Explain centralized and distributed bus arbitration approaches. [10]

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
