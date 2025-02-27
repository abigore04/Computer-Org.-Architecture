# Homework 1 Solution Manual
---
## 1. Explain what this program does and how it does it. Provide as much detail as possible (expected word count 100) [25 marks]
The fourth line of our program represents the first "executive step", `step0:`
```assembly
mov r0, #2
mov r1, #10
```
Here, we can observe our program's "starting point" where, using the "move" (`mov`) instruction, we initialized our register `r0` with an immediate value of **2**, using the immediate value indicator **`#`**. Next, we did the similar thing, but with the value **10** and register `r1`.<br><br>
From `step1:` till `step5:` we can notice the repetition of the same 3 lines of code:
```assembly
cmp r0, r1
beq step10
add r0, #2
```
The first instruction in this block of code, `cmp r0, r1`, is responsible for comparing the values of two registers, `r0` and `r1`, using the "compare" (`cmp`) instruction. By subtracting the value of `r1` from the value of `r0`, `cmp` updates the condition flags (**NZCV**), which are used in subsequent conditional instructions. It is worth mentioning that by doing so, `cmp` does not store any value.<br><br>
The next instruction, `beq` ("Branch If Equal) in `beq step10`, will check if the **Z** (Zero) flag is set to **1**, and if so, we will jump into `step10`. Otherwise, we will continue with the next line of code.<br><br>
The last line of our 3-line code snippet, `add r0, #2`, takes care of the arithmetic manipulation. Using the `add` instruction, we simply increase the value of the `r0` register by **2**. 


## 2. You have been asked to improve this program. Suggest two key changes you would make and why you would make them. You should base your answer on the topics found in Lecture 2.2, Branching and Iteration (expected word count 100) [25 marks]

## 3. Implement your code changes and test them. Include the changed code in your answer document. Include detailed comments in your code. [50 marks]
