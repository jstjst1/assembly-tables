# Assembly Calculator Build and Run Instructions

## What This Program Does
This is a calculator written in Assembly language! Assembly is the lowest-level programming language that talks directly to your computer's processor. It's like giving instructions directly to the computer's brain instead of using a translator.

## How to Build and Run

### On Linux/Mac:
```bash
# Step 1: Assemble the code (turn our text into computer language)
as -64 calculator.s -o calculator.o

# Step 2: Link it (connect all the pieces together)
ld calculator.o -o calculator

# Step 3: Run the program!
./calculator
```

### On Windows (using WSL - Windows Subsystem for Linux):
```bash
# First install WSL if you don't have it
# Then use the same commands as Linux above
```

## What Each Step Does:

1. **Assembling** (`as` command): 
   - Takes our human-readable assembly code
   - Converts it to machine code (1s and 0s the computer understands)
   - Creates an object file (.o)

2. **Linking** (`ld` command):
   - Takes the object file
   - Connects it with system libraries
   - Creates the final executable program

3. **Running** (`./calculator`):
   - Starts our program
   - Shows the calculator menu
   - Lets you do math!

## How the Calculator Works:

1. Shows you a menu with options (Add, Subtract, Multiply, Divide, Exit)
2. You type a number (1-5) to choose what you want to do
3. If you pick math operation, it asks for two numbers
4. It does the math and shows you the answer
5. Goes back to the menu so you can do more math
6. Type 5 to exit when you're done

## Why Assembly Language?

- **Direct Control**: We're talking directly to the computer's processor
- **Speed**: No translator needed - the computer understands immediately
- **Learning**: Helps understand how computers really work inside
- **Challenge**: It's like solving a puzzle with very specific rules

## Fun Facts:

- Each line of assembly usually does just ONE tiny thing
- We have to tell the computer EVERYTHING step by step
- Regular programming languages do hundreds of assembly instructions with just one line of code
- Assembly is what ALL other programming languages eventually become

## Registers (Computer's Temporary Memory):

- **%rax**: Like the computer's main workspace
- **%rbx**: Another workspace for calculations  
- **%rcx**: Often used for counting
- **%rdx**: Used for math operations and remainders
- **%rsi**: Points to data we want to read
- **%rdi**: Points to where we want to put data

Think of registers like the computer's hands - it uses them to hold and work with information!
