; thourough.s - Complete standalone assembly for Cortex-M7 in Keil
                PRESERVE8
                THUMB

; ============================================================
; 1. Define the stack (used by __initial_sp)
; ============================================================
                AREA    STACK, NOINIT, READWRITE, ALIGN=3
Stack_Mem       SPACE   0x400           ; 1 KB of stack space
__initial_sp                            ; Label for top of stack

; ============================================================
; 2. Vector table (must be at address 0)
; ============================================================
                AREA    RESET, DATA, READONLY
                EXPORT  __Vectors
                EXPORT  __Vectors_End
                EXPORT  __Vectors_Size

__Vectors
                DCD     __initial_sp            ; 0: Initial Stack Pointer
                DCD     Reset_Handler           ; 1: Reset Handler
                DCD     Default_Handler         ; 2: NMI
                DCD     Default_Handler         ; 3: HardFault
                DCD     Default_Handler         ; 4: MemManage
                DCD     Default_Handler         ; 5: BusFault
                DCD     Default_Handler         ; 6: UsageFault
                DCD     0                       ; 7: Reserved
                DCD     0                       ; 8: Reserved
                DCD     0                       ; 9: Reserved
                DCD     0                       ; 10: Reserved
                DCD     Default_Handler         ; 11: SVC
                DCD     Default_Handler         ; 12: DebugMon
                DCD     0                       ; 13: Reserved
                DCD     Default_Handler         ; 14: PendSV
                DCD     Default_Handler         ; 15: SysTick
                ; Add more interrupt vectors here if needed
__Vectors_End

__Vectors_Size  EQU     __Vectors_End - __Vectors

; ============================================================
; 3. Code section
; ============================================================
                AREA    |.text|, CODE, READONLY

; ============================================================
; Reset Handler (entry point after power-up)
; ============================================================
Reset_Handler   PROC
                EXPORT  Reset_Handler
				;------DATA ASSGINING------
			;---------------ARRAY SUM EXAMPLE------
                      ; ----- Subroutine Call -----
                MOVS    r0, #5
                BL      my_delay          ; Call delay (does nothing but return)
                ADDS    r0, #1

                B       main_loop

my_delay
                PUSH    {r1}              ; Save r1 (preserve it)
                MOVS    r1, #0x10000
delay_loop 
                SUBS    r1, #1
                BNE     delay_loop
                POP     {r1}              ; Restore r1
                BX      LR                ; Return to caller

main_loop       B       main_loop

                 

; ============================================================
; 4. Read-Write Data section (myconst in RAM)
; ============================================================
                AREA    Mydata, DATA, READWRITE   ; <-- FIX: Moved outside |.text|
array_start     DCD     1,2,3,4,5 
byte_array		DCD		0xAA ,0XBB,0XCC,0XDD


; ============================================================
; Default handler for all other exceptions (weak, infinite loop)
; ============================================================
                AREA    |.text|, CODE, READONLY   ; <-- FIX: Back to code section for handler

Default_Handler PROC
                EXPORT  NMI_Handler
                EXPORT  HardFault_Handler
                EXPORT  MemManage_Handler
                EXPORT  BusFault_Handler
                EXPORT  UsageFault_Handler
                EXPORT  SVC_Handler
                EXPORT  DebugMon_Handler
                EXPORT  PendSV_Handler
                EXPORT  SysTick_Handler

NMI_Handler
HardFault_Handler
MemManage_Handler
BusFault_Handler 
UsageFault_Handler
SVC_Handler
DebugMon_Handler
PendSV_Handler
SysTick_Handler
                B       .
                ENDP

                END                 ; <-- END now at the very end