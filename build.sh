```bash
#!/bin/bash
# Build script for the Assembly Calculator
# This script does all the steps to turn our assembly code into a working program!

echo "🔧 Building Assembly Calculator..."
echo "=================================="

# Step 1: Assemble the source code
# This turns our human-readable assembly into computer language
echo "📝 Step 1: Assembling calculator.s with NASM..."
nasm -f elf64 calculator.s -o calculator.o

# Check if assembly worked
if [ $? -eq 0 ]; then
    echo "✅ Assembly successful!"
else
    echo "❌ Assembly failed!"
    exit 1
fi

# Step 2: Link the object file
# This connects our code with system functions to make a complete program
echo "🔗 Step 2: Linking object file..."
ld calculator.o -o calculator

# Check if linking worked
if [ $? -eq 0 ]; then
    echo "✅ Linking successful!"
else
    echo "❌ Linking failed!"
    exit 1
fi

# Clean up intermediate files (optional)
echo "🧹 Step 3: Cleaning up temporary files..."
rm calculator.o

echo ""
echo "🎉 Build complete! Your calculator is ready!"
echo "💻 Run it with: ./calculator"
echo ""
echo "📋 What you can do with the calculator:"
echo "   1. Add two numbers (like 5 + 3)"
echo "   2. Subtract two numbers (like 10 - 4)" 
echo "   3. Multiply two numbers (like 6 × 7)"
echo "   4. Divide two numbers (like 20 ÷ 4)"
echo "   5. Exit the program"
echo ""
echo "🚀 Have fun calculating!"

section .text
global _start              ; defined an entry point for the program

_start:                    ; start of the entry point
    mov     edx, len        ; edx holds the length of the message for printing (could use binary value 13)
    mov     ecx, msg        ; ecx holds the message
    mov     ebx, 1          ; 1 is for writing to STDOUT file
    mov     eax, 4          ; invokes SYS_WRITE (kernel opcode 4), eax executes the syscalls by opcode
    int     80h             ; execute the instructions, actually invoke a software interrupt

    mov     ebx, 0          ; return exit status 0 - indicating no errors
    mov     eax, 1          ; invokes SYS_EXIT (kernel opcode 1) to exit the program gracefully
    int     80h
```
