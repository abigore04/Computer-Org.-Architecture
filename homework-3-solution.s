.global _start

_start:
    ldr r0, =array        // loading addr of arr into r0 reg
    ldr r1, =n            // ...addr of n into r1
    ldr r2, =index1       // ...addr of index1 into r2
    ldr r3, =index2       // ...addr of index 2 into r3

    ldr r1, [r1]          // dereferencing to get actual value of n
    ldr r2, [r2]          // of index1
    ldr r3, [r3]          // of index2

    bl swap     // "branch with link" to swap func
			    // like bookmark, keeps return addr in lr

    mov r7, #1            // syscall for exit
    svc 2                 // triggerring system call

// swap func, swaps two values based on their index position in the array
swap:
    stmfd sp!, {r4, r5, lr}    // make space on stack for r4, r5, and link reg

    // validate index1. It must be [0, n)
    cmp r2, #0              // compare index1 with 0
    blt invalIndex           // if it less than 0, branch to invalid
    cmp r2, r1              // compare index1 with n
    bge invalIndex             // if it more than or equal to n, branch to invalid
    
    // validate index2
    cmp r3, #0                
    blt invalIndex            
    cmp r3, r1                
    bge invalIndex            

    // calculating the byte offset for index1 and index2 (size of int is 4 bytes)
    lsl r4, r2, #2            // r4 = index1*4 
    lsl r5, r3, #2            // r5 = index2*4 
    
    // calculating the actual memory adress of elements at those indexes
    add r4, r0, r4            // considering the byte shift
    add r5, r0, r5            

    // performing swap operation (use tmp registers r6 and r7)
    ldr r6, [r4]               // load array[index1] into r6
    ldr r7, [r5]               // load array[index2] into r7
    str r7, [r4]               // store array[index2] into array[index1]
    str r6, [r5]               // store array[index1] into array[index2]

    mov r0, #0                 // setting return value to 0, meaning success
    b end                // go to end

invalIndex:
    mov r0, #-1                // setting return value to -1, meaning failure

end:
    ldmfd sp!, {r4, r5, lr}    // to restore r4 r5 and link reg from stack
    bx lr                      // go back to caller

// data section
.section .data
array:  .word 11, 12, 13, 14, 15, 16  // array with integer elements
n:      .word 6                   // the size of the array
index1: .word 3                  // elemnt at index 3 (14)
index2: .word 5                 // element at index 5 (16)
