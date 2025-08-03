; Multiplication Times Table (1-15 x 1-15)
; This program displays a complete times table for learning

section .data
    title       db "Multiplication Times Table (1-15)", 10, 10
    title_len   equ $ - title
    
    ; Header row numbers
    header      db "    1   2   3   4   5   6   7   8   9  10  11  12  13  14  15", 10
    header_len  equ $ - header
    
    ; Line separator
    line        db "  +-----------------------------------------------------------", 10
    line_len    equ $ - line
    
    pipe        db " |"
    newline     db 10

section .bss
    num_str     resb 4      ; Buffer for number string
    result      resb 4      ; Buffer for result
    row         resb 1      ; Current row
    col         resb 1      ; Current column

section .text
    global _start

_start:
    ; Print title
    mov eax, 4
    mov ebx, 1
    mov ecx, title
    mov edx, title_len
    int 0x80
    
    ; Print header
    mov eax, 4
    mov ebx, 1
    mov ecx, header
    mov edx, header_len
    int 0x80
    
    ; Print line separator
    mov eax, 4
    mov ebx, 1
    mov ecx, line
    mov edx, line_len
    int 0x80
    
    ; Main loop: rows 1-15
    mov byte [row], 1
    
row_loop:
    ; Print row number (left side)
    mov al, [row]
    call print_number_padded
    
    ; Print " |"
    mov eax, 4
    mov ebx, 1
    mov ecx, pipe
    mov edx, 2
    int 0x80
    
    ; Column loop: 1-15
    mov byte [col], 1
    
col_loop:
    ; Calculate row * col using 16-bit arithmetic
    mov al, [row]
    mov bl, [col]
    mov ah, 0       ; Clear high byte
    mul bl          ; Result in AX (16-bit)
    
    ; Print result with padding
    call print_result_padded
    
    ; Next column
    inc byte [col]
    cmp byte [col], 16
    jl col_loop
    
    ; Print newline
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80
    
    ; Next row
    inc byte [row]
    cmp byte [row], 16
    jl row_loop
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80

; Print number with padding (for row labels)
print_number_padded:
    cmp al, 10
    jl single_digit_row
    
    ; Two digit number
    mov bl, 10
    mov ah, 0
    div bl
    add al, '0'
    mov [num_str], al
    add ah, '0'
    mov [num_str + 1], ah
    
    mov eax, 4
    mov ebx, 1
    mov ecx, num_str
    mov edx, 2
    int 0x80
    ret
    
single_digit_row:
    ; Single digit with space padding
    mov [num_str], byte ' '
    add al, '0'
    mov [num_str + 1], al
    
    mov eax, 4
    mov ebx, 1
    mov ecx, num_str
    mov edx, 2
    int 0x80
    ret

; Print result with padding (for table cells) - AX contains result
print_result_padded:
    ; Convert 16-bit number to string with padding
    cmp ax, 100
    jge three_digit
    cmp ax, 10
    jge two_digit
    
    ; Single digit (1-9)
    mov [result], byte ' '
    mov [result + 1], byte ' '
    add al, '0'
    mov [result + 2], al
    mov byte [result + 3], ' '
    jmp print_result
    
two_digit:
    ; Two digits (10-99)
    mov [result], byte ' '
    mov bl, 10
    div bl
    add al, '0'
    mov [result + 1], al
    add ah, '0'
    mov [result + 2], ah
    mov byte [result + 3], ' '
    jmp print_result
    
three_digit:
    ; Three digits (100-225)
    mov bl, 100
    div bl
    add al, '0'
    mov [result], al
    mov al, ah
    mov ah, 0
    mov bl, 10
    div bl
    add al, '0'
    mov [result + 1], al
    add ah, '0'
    mov [result + 2], ah
    mov byte [result + 3], ' '
    
print_result:
    mov eax, 4
    mov ebx, 1
    mov ecx, result
    mov edx, 4
    int 0x80
    ret
