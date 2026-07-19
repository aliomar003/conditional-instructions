# Conditional Instructions in Assembly

## Objective

The objective of this activity was to learn how conditional instructions work in x86 Assembly language. The programs use comparison instructions and conditional jumps to control program execution.

## Development Environment

* Linux
* Intel x86 architecture
* NASM assembler
* GNU linker
* GDB debugger
* GitHub Codespaces

## Task 1: Generate Even Numbers up to 20

The first program generates and displays the even numbers from 2 through 20. The program begins with the value 2 and adds 2 after each iteration.

The `cmp` instruction compares the current number with 20. The `jle` instruction returns execution to the loop while the number is less than or equal to 20.

### Expected Output

```text
2
4
6
8
10
12
14
16
18
20
```

### Assemble and Run

```bash
nasm -f elf32 even_numbers.asm -o even_numbers.o
ld -m elf_i386 even_numbers.o -o even_numbers
./even_numbers
```

## Task 2: Find the Largest Number

The second program compares five initialized integer values and stores the greatest value in an uninitialized variable named `largest`.

### Input Values

| Variable | Value |
| -------- | ----: |
| num1     |    17 |
| num2     |    42 |
| num3     |     8 |
| num4     |    31 |
| num5     |    25 |

The expected value stored in `largest` is `42`.

The program initially assumes that `num1` is the largest value. It then compares each remaining number with the current value of `largest`. When a greater value is found, the program updates the `largest` variable.

### Assemble and Run

```bash
nasm -f elf32 -g -F dwarf largest_number.asm -o largest_number.o
ld -m elf_i386 largest_number.o -o largest_number
./largest_number
```

## Debugging

The following GDB commands were used:

```gdb
gdb ./largest_number
layout asm
layout regs
watch (int) largest
break _start
run
stepi
```

The following command can be used to display the final value:

```gdb
print (int) largest
```

The final value stored in `largest` is:

```text
42
```

## Flowchart

![Conditional Instructions Flowchart](conditional_flowchart.png)

## Challenges Encountered

One challenge was understanding how the `cmp` instruction works with conditional jump instructions. The `cmp` instruction does not store a result. Instead, it changes processor flags that are examined by instructions such as `jle`.

Another challenge was displaying integer values as characters. A numerical value cannot be printed directly as readable text, so the program converts each digit into its ASCII representation before sending it to the console.

Debugging the second program also required careful use of GDB. Setting a watchpoint on the `largest` variable made it possible to observe each time the value changed. This helped confirm that the comparisons and conditional jumps were working correctly.

## Files

* `even_numbers.asm` — generates even numbers from 2 through 20
* `largest_number.asm` — finds the largest of five integers
* `conditional_flowchart.png` — flowchart for the programs
* `README.md` — activity documentation
