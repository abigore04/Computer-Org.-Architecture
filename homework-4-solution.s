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
