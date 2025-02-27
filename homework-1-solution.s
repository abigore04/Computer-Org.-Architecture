.global _start
_start:
  mov r0, #2     // initialize r0 register to the immediate value of 2
  mov r1, #10    // initialize r1 register to the immediate value of 10
  mov r2, #0     // initialize counter register r2 to 0 

loop:           
  cmp r2, #5     // comparing counter r2 with 5
  beq end        // if r2 equals 5, branch to end
  cmp r0, r1     // comparing r0 with r1
  beq end        // if r0 equals r1, branch to end
  add r0, #2     // incrementing r0 by 2
  add r2, #1     // incrementing the counter r2 by 1
  b loop         // branch (repeat) the "loop" when none of the conditions are satisfied 

end:             // if r0 equals r1 "or" r2 equals 5 program ends
  svc 2          // "system call" 
