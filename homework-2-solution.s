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
