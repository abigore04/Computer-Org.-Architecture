``` assembly
.global _main
_main:
    ldr r0, =test_case_1  // to load addr of test_case_1
    ldr r1, =output_upper_1  // to load addr of output_upper_1
    bl convert_to_upper      // store in output_upper_1

    ldr r0, =test_case_1  // to load addr of test_case_1
    ldr r1, =output_lower_1  // to load addr of output_lower_1
    bl convert_to_lower      // stor in output_lower_1

  
    ldr r0, =test_case_2    // same with test case 2
    ldr r1, =output_upper_2  
    bl convert_to_upper      

    ldr r0, =test_case_2  
    ldr r1, =output_lower_2  
    bl convert_to_lower      

    svc 2                   // end

// UPPER

convert_to_upper:          // func to convert string to the uppercase
    mov r2, #0              // initialize r0 with immediate 0

upper_loop:
    ldrb r3, [r0, r2]       // load a byte from test case into r3
    cmp r3, #0             // to check if the end of the string is reached
    beq upper_ready          // if end is reached, exit the loop
    cmp r3, #'a'            // check if char is >= 'a'
    blt skip_upper_case     // if it is less, we skip conversion
    cmp r3, #'z'           // to check if char is <= 'z'
    bgt skip_upper_case     // if it is greater, skip conversion
    sub r3, r3, #32        // converting to the uppercase

skip_upper_case:
    strb r3, [r1, r2]      // store the converted byte in the output
    add r2, r2, #1        // move to the next char
    b upper_loop            // repeat the loop

upper_ready:
    bx lr                    // the return from func

// LOWER

convert_to_lower:           // func to convert string to lowercase
    mov r2, #0             

lower_loop:
    ldrb r3, [r0, r2]        // load a byte from test case into r3
    cmp r3, #0              // check if the end of string is reached or not
    beq lower_ready          // if yes then we exit loop
    cmp r3, #'A'            // check if the character is >= 'A'
    blt skip_lower_case    // if it's less then skip conversion
    cmp r3, #'Z'            // check if the character is <= 'Z'
    bgt skip_lower_case      // if greater then we skip conversion
    add r3, r3, #32         // convert to lowercase

skip_lower_case:
    strb r3, [r1, r2]        // store the converted byte in the output
    add r2, r2, #1          // move to the next char
    b lower_loop            // repeat the loop

lower_ready:
    bx lr                   // return from func

// TEST AND RESULTS
.data
test_case_1: .asciz "... This STRIng conTainS test data: likE the AT @ SIGn and the PERCent % sign TOo!"
test_case_2: .asciz "EverYone sAys theY lOve NatuRe UntIl thEy RealIze hOw daGeroUs sHe Can bE."
output_upper_1: .space 256  // Spaces for uppercase/lowercase results
output_lower_1: .space 256  
output_upper_2: .space 256  
output_lower_2: .space 256  
```


## What the Code Does:

The code is used to convert the literal characters from the sentences to uppercase and lowercase. It has two test cases and stores the results in predefined memory locations.

## 1. Loading the Test Cases
Our program first starts with the loading the addresses of defined test cases into some registers:
- `test_case_1` and `test_case_2` are out input strings to see if out program works.
- `output_upper_1`, `output_lower_1`, `output_upper_2`, `output_lower_2` are the memory locations where our results will be stored.
We load addresses of test cases and output results (in upper or lower) into register for future manipulation. Then we call the function to convert to upper/lower case.

## 2. Uppercase Conversion
`convert_to_upper` function is responsible for the conversion of a string to uppercase.

The function starts by initializing `r2` to 0 using `mov r2, #0`, which is used to traverse the string. It then enters the loop where `ldrb r3, [r0, r2]` loads each of our characters into `r3`, and `cmp r3, #0` checks whether or not the end of the string is reached. If the char is between `'a'` and `'z'`, `sub r3, r3, #32` converts it to the **uppercase** by subtracting 32. The converted character is then stored using offset addressing `strb r3, [r1, r2]`, `r2` is incremented with `add r2, r2, #1`, and our loop then repeats until the string is fully processed. lastly, `bx lr` returns control to the caller.

## 3. Lowercase Conversion
The `convert_to_lower` function is responsible for the conversion of a string to lowercase.  

The process is similar to the one in `convert_to_upper`. Only differences are that we use the range between uppercase `A` and `Z`, and we use `add r3, r3, #32` instead of `sub`.

## 4. Test Cases and Results
The `.data` section defines the input strings (test cases) and reserves space for the future results:
- `test_case_1` and `test_case_2` are the input strings containing mixed-case characters to test if our program performs as expected.
- `output_upper_1`, `output_lower_1`, `output_upper_2`, `output_lower_2` are buffers of 256 bytes each to store the converted strings.

## Photo Proofs
![Screenshot 2025-03-22 232022](https://github.com/user-attachments/assets/042233c2-99db-4b92-a5ea-8db1a3c94aad)
![Screenshot 2025-03-22 232045](https://github.com/user-attachments/assets/d55d6ace-965f-4fa5-8c7f-82f66c60c6d4)



