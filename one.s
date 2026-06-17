; file: one.s - ARMasm syntax for Keil
                AREA    MyProgram, CODE, READONLY
                THUMB
                EXPORT  main

main            PROC
                MOVS    r0, #10
                MOVS    r1, #20
                ADDS    r2, r0, r1

loop            B       loop
                ENDP

                END