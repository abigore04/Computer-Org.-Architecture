``` assembly
.global _start

_start:
    ldr r0, =array        // loading addr of arr into r0 reg
    ldr r1, =n             // ...addr of n into r1
    ldr r2, =index1       // ...addr of index1 into r2
    ldr r3, =index2       // ...addr of index 2 into r3

    ldr r1, [r1]          // dereferencing to get actual value of n
    ldr r2, [r2]          // of index1
    ldr r3, [r3]           // of index2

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
    lsl r5, r3, #2             // r5 = index2*4 
    
    // calculating the actual memory adress of elements at those indexes
    add r4, r0, r4            // considering the byte shift
    add r5, r0, r5            

    // performing swap operation (use tmp registers r6 and r7)
    ldr r6, [r4]             // load array[index1] into r6
    ldr r7, [r5]               // load array[index2] into r7
    str r7, [r4]              // store array[index2] into array[index1]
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
n:      .word 6                         // the size of the array
index1: .word 3                     // elemnt at index 3 (14)
index2: .word 5                     // element at index 5 (16)

```


# Array Elements Swapping Program using ARM Assembly

### About
This program performs the operation of swapping the values of two elements of an array consisting of n elements based on their index positions. Array position counting here is bounded between 0 and n-1 inclusively. Here, the concept of stack in assembly is practically introduced. 

---
### Step-by-Step Code Overview 

##### 1. Loading and Dereferencing:
- First we need to load the information provided in the data section into the register `r0`, `r1`, `r2`, `r3` to work with. We use `ldr` to load the memory addresses of the `array`, `n` (size of the array), `index1` (index of the first element we are interested in to swap), `index2` (index of the second element). 
``` assembly
ldr r0, =array        // loading addr of arr into r0 reg
ldr r1, =n            // ...addr of n into r1
ldr r2, =index1       // ...addr of index1 into r2
ldr r3, =index2       // ...addr of index 2 into r3
```

- Then we use dereferencing using the square brackets to get the actual values located in the addresses we have previously loaded (except `r0`).
	- `r1` gets the array size (6)
	- `r2` gets index1 value (3)
	- `r3` gets index2 value (5)
``` assembly
ldr r1, [r1]          // dereferencing to get actual val of n
ldr r2, [r2]          // of index1
ldr r3, [r3]          // of index2
```

- After that we branch to the **swap** function using `bl swap`. `bl` - "Branch with link" saves the return address in the link register `lr`. 

##### 2. Swap Function
- When we first enter the `swap` function, `stmfd sp!, {r4, r5, lr}` appears. This saves the contents of the `r4`, `r5`, and `lr` registers onto the stack in order to preserve their original values. The reason it is done is because these registers will be used inside the function, and we don’t want to lose their initial contents. The stack pointer (`sp`) is also updated to point to the new top of the stack after this operation.
``` assembly
swap:
    stmfd sp!, {r4, r5, lr}
```

- Next, we want to ensure that the indices fit into the bounds of the array size. We compare the values of `index1` and `index2` with `n`, then using `bge` (branch is greater than or equal) we want to make sure that the index is less than `n`. Then we compare the values of `index1` and `index2` with `0`, then using `blt` (branch if less than) we make sure that index is not negative. If one of those 2 conditions will not be satisfied, program will jump to `invalIndex` function.  
``` assembly
// validate index1. It must be [0, n)
cmp r2, #0 
blt invalIndex
cmp r2, r1 
bge invalIndex 
    
// validate index2
cmp r3, #0                
blt invalIndex            
cmp r3, r1                
bge invalIndex 
```

- Using "logical shift left" `lsl`  we compute how many bytes to move from the start of the array to reach the element at `index1` and then at `index2`. Since integer takes 4 bytes, we use 2 as a parameter in `lsl` (recall the structure of `lsl`:  `lsl dest, src, #n`, where dest = src × 2^n ). This gives us the exact byte offset from the base address.
``` assembly
lsl r4, r2, #2 
lsl r5, r3, #2
```

- Next we just simply calculate the actual memory address of elements at those indices by adding `r4` and then `r5` to the address of our array `r0`, as we know that pointer to the array points to the first element of the array. 
``` assembly 
add r4, r0, r4            // considering the byte shift
add r5, r0, r5
```

- Now we reached the actual "swapping" operation of our swap function. In contrast to C, where one temporary (`tmp`) variable was enough to swap the values of two variables, in Assembly we have to do it using 2 temporary registers, as doing it otherwise as in C will lead to overwriting a value before it can be stored elsewhere. After storing the addresses in `r4` and `r5`, we load the actual values from the array into `r6` and `r7`. We then swap them by storing the value in `r7` at the address in `r4`, and the value in `r6` at the address in `r5`. This effectively swaps the elements at `index1` and `index2`. 
``` assembly 
ldr r6, [r4]               
ldr r7, [r5]               
str r7, [r4]               
str r6, [r5]               
```

- Then the function ends and jumps to the `end` label.

##### 3. End
- Here the `ldmfd sp!, {r4, r5, lr}` operation restores the values from the stack into the  registers `r4`, `r5`, and `lr` in reverse order of how they were saved. Additionally the stack pointer is incremented to point to the new top of the stack after the registers have been restored. This means that we return the previously saved values of these registers that we saved earlier, and then we return to the caller. 
``` assembly
end:
    ldmfd sp!, {r4, r5, lr}    
    bx lr
```

- Eventually our program terminates with a system call operation (`svc 2`).

---

## See How it Works
#### When we start the program:
![image](https://github.com/user-attachments/assets/93530dc5-20ac-45d9-b3c3-c50c0e464497)

#### When we finished the program (14 and 16 are swapped)
![image](https://github.com/user-attachments/assets/edc06825-2c40-468f-9068-3e05b2fb1da8)

