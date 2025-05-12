### Bonus Video

1. Part 1: https://www.youtube.com/watch?v=DVHaj6sP8ts&ab_channel=FaridIbadov
2. Part 2: https://www.youtube.com/watch?v=dEFDK3LwXZU&ab_channel=FaridIbadov

# Homework 4 Solution
---
### Code:
``` assembly
.global _start
_start:
 
 adds r4, r5, #4
 mla r1, r2, r3, r4
 ldr r6, [r0], #4
 str r7, [r0, r6]
 ldr r7, [r0], #8
 bl 0x18
 adds r2, r1, r9
 muls r1, r2, r3
 str r7, [r0, r6]
 str r8, [r0], r1
 LDR r8, [r0, r4]!
 b 0x30
 ldr r7, [r0], #8
 str r8, [r0], #-8
 b 0x0
```
 ---
 ### Is it correct?
 ![image](https://github.com/user-attachments/assets/c1aebfc3-f86c-4de2-87d3-3a259d6d5c00)
 ---
 ### Convert to Binary and Determine Instruction Type

e2954004  1110 00 1 0100 1 0101 0100 000000000100      Data-processing

e0214392  1110 00 00 001 0 0001 0100 0011 1001 0010    Data-processing

e4906004  1110 01 0 0 1 0 0 1 0000 0110 000000000100   Memory instructions

e7807006  1110 01 1 1 1 0 0 0 0000 0111 000000000110   Memory instructions

e4907008  1110 01 0 0 1 0 0 1 0000 0111 000000001000   Memory instructions

ebffffff  1110 10 11 111111111111111111111111          Branch instructions

e0912009  1110 00 0 0100 1 0001 0010 000000001001      Data-processing

e0110392  1110 00 00 000 1 0001 0000 0011 1001 0010    Data-processing

e7807006  1110 01 1 1 1 0 0 0 0000 0111 000000000110   Memory instructions

e6808001  1110 01 1 0 1 0 0 0 0000 1000 000000000001   Memory instructions

e7b08004  1110 01 1 1 1 0 1 1 0000 1000 000000000100   Memory instructions

eaffffff  1110 10 10 111111111111111111111111          Branch instructions

e4907008  1110 01 0 0 1 0 0 1 0000 0111 000000001000   Memory instructions

e4008008  1110 01 0 0 0 0 0 0 0000 1000 000000001000   Memory instructions

eafffff0  1110 10 10 111111111111111111110000          Branch instructions

### What we know
- Op-Codes:
  - 00: Data-processing instruction
  - 01: Memory instruction
  - 10: Branch instruction

- Instruction Formats:
1. Data-Processing Format:
cond | 00 | I | opcode | S | Rn | Rd | Src2

2. Memory Instruction Format:
cond | 01 | I | P | U | B | W | L | Rn | Rd | Offset

3. Branch Instruction Format:
cond | 10 | L | Offset

### Implementation

#### Data-Processing Instructions

Instructions in this category can be identified when bits `[27:26]` are set to `00`. These are primarily arithmetic or logical operations. Key points:
* Operand type: Bit 25 tells us if the second operand is immediate (`1`) or comes from a register (`0`).
* Multiplication: Detected via a unique bit pattern in positions `[7:4]`.
* Flag updates: The S bit determines whether condition flags are modified.
* Sources: Details found in slides.


#### Memory Instructions

These are marked by `01` in bits `[27:26]`, indicating load/store operations. To decode:
- Instruction type: Bits L (bit 20) and B (bit 22) distinguish between LDR, STR, LDRB, and STRB.
- Offset behavior: Bits P (bit 24) and W (bit 21) define pre/post-indexing.
- Direction: Bit U (bit 23) reveals whether the offset is added or subtracted.
- Register fields: Base and source/destination registers are extracted from specific instruction segments.
- Sources: Explained in lecture recordings.

#### Branch Instructions

Branch instructions use `10` in bits `[27:26]` as their identifier. Bits `[25:24]` reveal the type:
- BL/B: If bit 24 is set, the instruction is `BL`, which saves the return address in `lr`. Otherwise, it's a standard `B`.
- Jump calculation: The branch offset is sign-extended, adjusted with two’s complement if negative, and added to PC+8.
- Sources: Explained in lecture recordings.



