# Homework 1 Solution Manual
---
```assembly
.global _start
_start:

step0:
	mov r0, #2
	mov r1, #10
	
step1:	
	cmp r0, r1
	beq step10
	add r0, #2
	
step2:	
	cmp r0, r1
	beq step10
	add r0, #2
	
step3:	
	cmp r0, r1
	beq step10
	add r0, #2
	
step4:	
	cmp r0, r1
	beq step10
	add r0, #2

step5:	
	cmp r0, r1
	beq step10
	add r0, #2
	
step10:
	svc 2
```
---
## 1. Explain what this program does and how it does it. Provide as much details as possible (expected word count 100) [25 marks]
The fourth line of our program represents the first "executive step", `step0:`
```assembly
step0:
	mov r0, #2
	mov r1, #10
```
Here, we can observe our program's "starting point" where, using the "move" (`mov`) instruction, we initialize our register `r0` with an immediate value of **2**, using the immediate value indicator `#`. Next, we do the similar thing, but with the value **10** and register `r1`.<br><br>
From `step1:` till `step5:` we can notice the repetition of the same 3 lines of code:
```assembly
cmp r0, r1
beq step10
add r0, #2
```
1. The first line in this block of code, `cmp r0, r1`, is responsible for comparing the values of two registers, `r0` and `r1`, using the "compare" (`cmp`) instruction. By subtracting the value of `r1` from the value of `r0`, `cmp` updates the condition flags (**NZCV**), which are used in subsequent conditional instruction. It is worth mentioning that by doing so, `cmp` does not store any value.<br><br>
2. The next instruction, `beq` ("Branch if Equal) in `beq step10`, will check if the **Z** (Zero) flag is set to **1**, and if so, we will jump into (*branch to*) `step10:`
```assembly
step10:
	svc 2
```
where our program will make a system call and will end, using the `svc 2` instruction. Otherwise, we will continue with the next line of code.<br><br>
3. The last line of our 3-line code snippet, `add r0, #2`, takes care of the arithmetic manipulation. Using the `add` instruction, we simply increase the value of the `r0` register by **2**.<br><br>

With `r0` initially set to **2**, we will increment it by 2 until `step5:` where `cmp` will set **Z** flag to 1, indicating that values of two registers are the same, and after that, `beq` will switch to `step10:` where eventually our program will stop.  


## 2. You have been asked to improve this program. Suggest two key changes you would make and why you would make them. You should base your answer on the topics found in Lecture 2.2, Branching and Iteration (expected word count 100) [25 marks]
1. The first change can be done by optimizing the iteration process, which was represented by 5 similar blocks of code. We can use the **loop** function to achieve that. This will reduce the size of the program without sacrificing the performance.
2. Another change is to add the **counter** register in order to track the number of iterations and not exceed the limit of 5 iterations.

## 3. Implement your code changes and test them. Include the changed code in your answer document. Include detailed comments in your code. [50 marks]

```assembly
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
```
