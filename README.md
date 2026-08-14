# Assembly Data Types and Structures (TASM)

### Laboratory Work No. 5: "Types, Kinds, Sizes of Data. Order of Placement in Data Segment"

This project demonstrates understanding of data types, their organization, and placement within the data segment of assembly language programs using Turbo Assembler (TASM).

---

## Project Overview

The laboratory work focuses on declaring and organizing variables of various data types and sizes in assembly language. The project includes single-dimensional, two-dimensional, and three-dimensional arrays, variables with different initialization methods, and comprehensive analysis of memory layout using the DEBUG debugger.

---

## Requirements and Objectives

### Part 1: Data Declaration in Assembly

Create an EXE-format assembly program with the following requirements:

- Declare variables of various types and sizes in the data segment
- Include both uninitialized and initialized variables
- Use different number systems for initialization (decimal, hexadecimal, binary, octal)
- Include single characters, character strings, and arrays
- Implement 1-byte, 2-byte, and 4-byte array elements
- Create arrays of different dimensions (1D, 2D, 3D)
- Use various initialization methods and uninitialized declarations

### Part 2: Compilation and Linking

Execute compilation and linking processes for the program using TASM and TLINK compilers.

### Part 3: DEBUG Analysis

Execute program in DEBUG debugger and perform the following:

- Demonstrate code segment disassembly
- Determine beginning and end addresses of data segment
- Mark all variable locations and boundaries
- Identify size and position of each declared variable
- Create necessary screen captures
- Write conclusions based on analysis

---

## Development Environment

### Tools and Technologies Used:

- **GUI Turbo Assembler** - Assembly compiler with graphical interface
- **DOSBox** - DOS emulator for Windows 11 compatibility
- **Far Manager** - File manager for file operations
- **TASM (Turbo Assembler)** - Assembly language compiler
- **TLINK (Turbo Linker)** - Linker for creating executables
- **DEBUG** - DOS debugger for program analysis

---

## Program Structure

### Main Assembly Program

```asm
.model small

sseg segment para stack 'stack'
    db 256 dup(?)
sseg ends

dseg segment para public 'data'
    ; Uninitialized byte variable
    byteVar db ?
    
    ; Variables with different number systems
    hexVar db 0Ah                   ; Hexadecimal (10 in decimal)
    binVar db 1010b                 ; Binary (10 in decimal)
    decVar db 65                    ; Decimal (ASCII 'A')
    octVar db 041h                  ; Octal representation
    
    ; Word and double word variables
    wordVar dw 1234h                ; 16-bit word
    dwordVar dd 12345678h           ; 32-bit double word
    uninitWord dw ?                 ; Uninitialized word
    
    ; Character and string variables
    charVar db 'A'                  ; Single character
    stringVar db 'Hello, World!','$' ; Character string with terminator
    len db $-stringVar              ; String length calculation
    
    ; One-dimensional arrays
    array1 db 1,2,3,4,5             ; 1-byte elements (5 elements)
    array2 dw 10,20,30              ; 2-byte elements (3 elements)
    array3 dd 100,200,300           ; 4-byte elements (3 elements)
    
    ; Two-dimensional arrays
    array2D db 2 dup(3 dup(?))      ; 2x3 uninitialized byte array
    
    ; Three-dimensional arrays
    array3D db 2 dup(2 dup(2 dup(?))) ; 2x2x2 uninitialized byte array
    
    ; Arrays with DUP initialization
    arrayDup1 db 5 dup(0)           ; 5 zeros
    arrayDup2 db 10 dup('0')        ; 10 ASCII '0' characters
    arrayDup3 dw 3 dup(4 dup(?))    ; 3 groups of 4 uninitialized words

dseg ends

cseg segment para public 'code'
    assume cs:cseg, ss:sseg, es:nothing

begin:
    assume ds:dseg
    mov bx, dseg
    mov ds, bx
    
    ; Program exit
    mov ah, 4Ch
    int 21h

cseg ends

end begin
```

---

## Data Segment Layout Analysis

### Variable Declaration Summary

| Variable Name | Type | Size | Initialization | Memory Offset |
|---|---|---|---|---|
| byteVar | BYTE | 1 | None (?) | 0000h |
| hexVar | BYTE | 1 | 0Ah (hex) | 0001h |
| binVar | BYTE | 1 | 1010b (binary) | 0002h |
| decVar | BYTE | 1 | 65 (decimal) | 0003h |
| octVar | BYTE | 1 | 041h (octal) | 0004h |
| wordVar | WORD | 2 | 1234h | 0005h |
| dwordVar | DWORD | 4 | 12345678h | 0007h |
| uninitWord | WORD | 2 | None (?) | 000Bh |
| charVar | BYTE | 1 | 'A' | 000Dh |
| stringVar | BYTE | 14 | "Hello, World!$" | 000Eh |
| len | BYTE | 1 | $ - stringVar | 001Ch |
| array1 | BYTE | 5 | 1,2,3,4,5 | 001Dh |
| array2 | WORD | 6 | 10,20,30 | 0022h |
| array3 | DWORD | 12 | 100,200,300 | 0028h |
| array2D | BYTE | 6 | 2x3 uninitialized | 0034h |
| array3D | BYTE | 8 | 2x2x2 uninitialized | 003Ah |
| arrayDup1 | BYTE | 5 | 5 dup(0) | 0042h |
| arrayDup2 | BYTE | 10 | 10 dup('0') | 0047h |
| arrayDup3 | WORD | 24 | 3x4 uninitialized | 0051h |

---

## Number System Representations

### Decimal System
```asm
decVar db 65        ; Value: 65 (ASCII character 'A')
```

### Hexadecimal System
```asm
hexVar db 0Ah       ; Value: 0A in hexadecimal = 10 in decimal
```

### Binary System
```asm
binVar db 1010b     ; Value: 1010 in binary = 10 in decimal
```

### Octal System
```asm
octVar db 041h      ; Value: 041 in octal = 33 in decimal
```

---

## Array Declarations

### One-Dimensional Arrays
```asm
array1 db 1,2,3,4,5        ; 5 byte elements
array2 dw 10,20,30         ; 3 word elements
array3 dd 100,200,300      ; 3 double-word elements
```

### Two-Dimensional Arrays
```asm
array2D db 2 dup(3 dup(?)) ; 2 rows x 3 columns
; Memory layout:
; Offset 0: row 0, column 0
; Offset 1: row 0, column 1
; Offset 2: row 0, column 2
; Offset 3: row 1, column 0
; ... and so on
```

### Three-Dimensional Arrays
```asm
array3D db 2 dup(2 dup(2 dup(?)))  ; 2x2x2 array
; Structure: 2 matrices, each 2x2
; Linear memory representation of 3D structure
```

### DUP Operator Usage
```asm
arrayDup1 db 5 dup(0)              ; Five zeros
arrayDup2 db 10 dup('0')           ; Ten ASCII '0' characters
arrayDup3 dw 3 dup(4 dup(?))       ; 3 groups of 4 uninitialized words
```

---

## Compilation and Linking Process

### Compile Program:
```
TASM /zi datatype.asm
TLINK /v datatype.obj
```

### Run in DEBUG:
```
DEBUG datatype.exe
D DS:0000           ; Display data segment
U CS:0000           ; Disassemble code segment
Q                   ; Quit DEBUG
```

---

## DEBUG Analysis Commands

### Data Segment Examination:
```
D DS:0000 001F      ; Display bytes 0000h-001Fh
D DS:0020 003Fh     ; Display bytes 0020h-003Fh
D DS:0040 005Fh     ; Display remaining data
```

### Code Segment Disassembly:
```
U CS:0000           ; Unassemble from code segment start
```

### Memory Dump with Interpretation:
```
G                   ; Go (execute program)
```

---

## Key Concepts

### Segment Directives

**SEGMENT Definition:**
```asm
sseg segment para stack 'stack'
    db 256 dup(?)
sseg ends
```

**Purpose:** Defines stack segment with 256 bytes

**Attributes:**
- `para` - Paragraph alignment (16-byte boundary)
- `stack` - Segment class
- Character string - Segment name for linker

### Variable Declaration

**Byte Declaration:**
```asm
byteVar db ?                ; Uninitialized byte
hexVar db 0Ah               ; Hexadecimal initialization
```

**Word Declaration:**
```asm
wordVar dw 1234h            ; 16-bit word
uninitWord dw ?             ; Uninitialized word
```

**Double Word Declaration:**
```asm
dwordVar dd 12345678h       ; 32-bit value
```

### String Handling

```asm
stringVar db 'Hello, World!','$'
len db $-stringVar          ; Calculate string length
; $ represents current offset
; $-stringVar gives length
```

---

## Memory Layout Example

### Segment Organization:

```
Code Segment (CS:0000)
├── Begin: Label
├── mov bx, dseg
├── mov ds, bx
├── mov ah, 4Ch
├── int 21h
└── (End of code)

Data Segment (DS:0000)
├── 0000h: byteVar (1 byte, uninitialized)
├── 0001h: hexVar (1 byte, value: 0Ah)
├── 0002h: binVar (1 byte, value: 0Ah)
├── 0003h: decVar (1 byte, value: 65d)
├── 0004h: octVar (1 byte, value: 041o)
├── 0005h: wordVar (2 bytes, value: 1234h)
├── 0007h: dwordVar (4 bytes, value: 12345678h)
├── 000Bh: uninitWord (2 bytes, uninitialized)
├── 000Dh: charVar (1 byte, value: 'A'/41h)
├── 000Eh: stringVar (14 bytes, "Hello, World!$")
├── 001Ch: len (1 byte, value: 0Eh/14d)
├── 001Dh: array1 (5 bytes, values: 1,2,3,4,5)
├── 0022h: array2 (6 bytes, values: 0A, 00, 14, 00, 1E, 00)
├── 0028h: array3 (12 bytes, 3 double-words)
├── 0034h: array2D (6 bytes, 2x3 structure)
├── 003Ah: array3D (8 bytes, 2x2x2 structure)
├── 0042h: arrayDup1 (5 bytes, all zeros)
├── 0047h: arrayDup2 (10 bytes, all '0'/30h)
└── 0051h: arrayDup3 (24 bytes, 3x4 structure)

Stack Segment (SS:0000)
├── 256 bytes of stack space
└── (used for return addresses, local variables)
```

---

## DEBUG Screenshots Analysis

### Key Points to Observe:

1. **Data Segment Start:** Address of first variable
2. **Variable Boundaries:** Each variable's exact location and size
3. **Hexadecimal Values:** Representation of numbers in memory
4. **String Representation:** ASCII characters in memory
5. **Array Structure:** Linear representation of multi-dimensional arrays
6. **Uninitialized Areas:** Random values marked with '?'

---

## Technical Notes

### Size Calculations:

- **1D Array:** Size = Element_Size × Element_Count
- **2D Array:** Size = Element_Size × Rows × Columns
- **3D Array:** Size = Element_Size × Depth × Rows × Columns

### DUP Operator:

```asm
db 5 dup(0)         ; Creates 5 bytes, each with value 0
db 3 dup(4 dup(?))  ; Creates 3 groups, each with 4 uninitialized words
```

### Number System Prefixes:

- `0Ah` or `0xA` - Hexadecimal (ends with h)
- `1010b` - Binary (ends with b)
- `65` - Decimal (no suffix)
- `041o` or `041q` - Octal (ends with o or q)

---

## Project Structure

```
assembly-data-types/
├── datatype.asm             ; Source code
├── datatype.exe             ; Compiled executable
├── datatype.obj             ; Object file
├── debug_output.txt         ; DEBUG session log
├── memory_layout.txt        ; Data segment analysis
├── screenshots/
│   ├── code_disassembly.png
│   ├── data_segment.png
│   ├── array_layout.png
│   └── debug_session.png
├── README.md                ; This file
└── report.pdf               ; Full laboratory report
```

---

## Compilation Steps

```bash
TASM /zi datatype.asm       ; Compile with debug info
TLINK /v datatype.obj       ; Link with debug info
DEBUG datatype.exe          ; Run in debugger
```

---

## Learning Outcomes

- Understanding of assembly data types and sizes
- Knowledge of memory organization in data segments
- Proficiency with array declarations and multi-dimensional arrays
- Understanding of different number systems in assembly
- Debugging and memory analysis skills
- Knowledge of DUP operator and initialization methods
- Experience with DEBUG debugger

---

# Типи, види, розміри даних. Порядок розміщення у сегменті даних (TASM)

### Лабораторна робота No. 5: "ТИПИ, ВИДИ, РОЗМІРИ ДАНИХ. ПОРЯДОК РОЗМІЩЕННЯ У СЕГМЕНТІ ДАНИХ"

Цей проект демонструє розуміння типів даних, їх організації та розміщення в сегменті даних програм мовою асемблера з використанням Turbo Assembler (TASM).

---

## Огляд проекту

Лабораторна робота зосереджена на оголошенні та організації змінних різних типів даних та розмірів мовою асемблера. Проект включає одновимірні, двовимірні та тривимірні масиви, змінні з різними методами ініціалізації та комплексний аналіз планування пам'яті за допомогою відлагоджувача DEBUG.

---

## Вимоги та цілі

### Частина 1: Оголошення даних у асемблері

Створити програму формату EXE мовою асемблера з такими вимогами:

- Оголосити змінні різних типів та розмірів у сегменті даних
- Включити як неініціалізовані, так і ініціалізовані змінні
- Використовувати різні системи числення для ініціалізації (десяткова, шістнадцяткова, двійкова, вісімкова)
- Включити окремі символи, рядки символів та масиви
- Реалізувати елементи масиву розміром 1 байт, 2 байти та 4 байти
- Створити масиви різних вимірностей (1D, 2D, 3D)
- Використовувати різні методи ініціалізації та неініціалізовані оголошення

### Частина 2: Компіляція та лінкування

Виконати процеси компіляції та лінкування програми з використанням компіляторів TASM та TLINK.

### Частина 3: Аналіз у DEBUG

Виконати програму в відлагоджувачі DEBUG та виконати такі операції:

- Продемонструвати дизасемблювання сегменту коду
- Визначити адреси початку та кінця сегменту даних
- Позначити місця всіх змінних та їхні межі
- Визначити розмір та положення кожної оголошеної змінної
- Створити необхідні копії екрану
- Написати висновки на основі аналізу

---

## Середовище розробки

### Використані інструменти та технології:

- **GUI Turbo Assembler** - Компілятор асемблера з графічним інтерфейсом
- **DOSBox** - Емулятор DOS для сумісності з Windows 11
- **Far Manager** - Файловий менеджер для операцій з файлами
- **TASM (Turbo Assembler)** - Компілятор мови асемблера
- **TLINK (Turbo Linker)** - Лінкувальник для створення виконуваних файлів
- **DEBUG** - Відлагоджувач DOS для аналізу програм

---

## Структура програми

### Основна програма на асемблері

```asm
.model small

sseg segment para stack 'stack'
    db 256 dup(?)
sseg ends

dseg segment para public 'data'
    ; Неініціалізована змінна типу byte
    byteVar db ?
    
    ; Змінні з різними системами числення
    hexVar db 0Ah                   ; Шістнадцяткова (10 у десятковій)
    binVar db 1010b                 ; Двійкова (10 у десятковій)
    decVar db 65                    ; Десяткова (ASCII 'A')
    octVar db 041h                  ; Вісімкова представлення
    
    ; Змінні типу word та double word
    wordVar dw 1234h                ; 16-бітне слово
    dwordVar dd 12345678h           ; 32-бітне подвійне слово
    uninitWord dw ?                 ; Неініціалізоване слово
    
    ; Змінні типу символ та рядок
    charVar db 'A'                  ; Окремий символ
    stringVar db 'Hello, World!','$' ; Рядок символів з завершувачем
    len db $-stringVar              ; Розрахунок довжини рядка
    
    ; Одновимірні масиви
    array1 db 1,2,3,4,5             ; Елементи типу byte (5 елементів)
    array2 dw 10,20,30              ; Елементи типу word (3 елементи)
    array3 dd 100,200,300           ; Елементи типу dword (3 елементи)
    
    ; Двовимірні масиви
    array2D db 2 dup(3 dup(?))      ; Неініціалізований масив 2x3 типу byte
    
    ; Тривимірні масиви
    array3D db 2 dup(2 dup(2 dup(?))) ; Неініціалізований масив 2x2x2 типу byte
    
    ; Масиви з ініціалізацією DUP
    arrayDup1 db 5 dup(0)           ; 5 нулів
    arrayDup2 db 10 dup('0')        ; 10 символів ASCII '0'
    arrayDup3 dw 3 dup(4 dup(?))    ; 3 групи з 4 неініціалізованих слів

dseg ends

cseg segment para public 'code'
    assume cs:cseg, ss:sseg, es:nothing

begin:
    assume ds:dseg
    mov bx, dseg
    mov ds, bx
    
    ; Вихід з програми
    mov ah, 4Ch
    int 21h

cseg ends

end begin
```

---

## Аналіз планування сегменту даних

### Резюме оголошення змінних

| Назва змінної | Тип | Розмір | Ініціалізація | Зміщення пам'яті |
|---|---|---|---|---|
| byteVar | BYTE | 1 | Немає (?) | 0000h |
| hexVar | BYTE | 1 | 0Ah (шіст.) | 0001h |
| binVar | BYTE | 1 | 1010b (двійк.) | 0002h |
| decVar | BYTE | 1 | 65 (десят.) | 0003h |
| octVar | BYTE | 1 | 041h (вісім.) | 0004h |
| wordVar | WORD | 2 | 1234h | 0005h |
| dwordVar | DWORD | 4 | 12345678h | 0007h |
| uninitWord | WORD | 2 | Немає (?) | 000Bh |
| charVar | BYTE | 1 | 'A' | 000Dh |
| stringVar | BYTE | 14 | "Hello, World!$" | 000Eh |
| len | BYTE | 1 | $ - stringVar | 001Ch |
| array1 | BYTE | 5 | 1,2,3,4,5 | 001Dh |
| array2 | WORD | 6 | 10,20,30 | 0022h |
| array3 | DWORD | 12 | 100,200,300 | 0028h |
| array2D | BYTE | 6 | 2x3 неініціалізований | 0034h |
| array3D | BYTE | 8 | 2x2x2 неініціалізований | 003Ah |
| arrayDup1 | BYTE | 5 | 5 dup(0) | 0042h |
| arrayDup2 | BYTE | 10 | 10 dup('0') | 0047h |
| arrayDup3 | WORD | 24 | 3x4 неініціалізований | 0051h |

---

## Представлення систем числення

### Десяткова система
```asm
decVar db 65        ; Значення: 65 (ASCII символ 'A')
```

### Шістнадцяткова система
```asm
hexVar db 0Ah       ; Значення: 0A у шістнадцятковій = 10 у десятковій
```

### Двійкова система
```asm
binVar db 1010b     ; Значення: 1010 у двійковій = 10 у десятковій
```

### Вісімкова система
```asm
octVar db 041h      ; Значення: 041 у вісімковій = 33 у десятковій
```

---

## Оголошення масивів

### Одновимірні масиви
```asm
array1 db 1,2,3,4,5        ; 5 елементів типу byte
array2 dw 10,20,30         ; 3 елементи типу word
array3 dd 100,200,300      ; 3 елементи типу double-word
```

### Двовимірні масиви
```asm
array2D db 2 dup(3 dup(?)) ; 2 рядки x 3 стовпці
; Планування пам'яті:
; Зміщення 0: рядок 0, стовпець 0
; Зміщення 1: рядок 0, стовпець 1
; Зміщення 2: рядок 0, стовпець 2
; Зміщення 3: рядок 1, стовпець 0
; ... і далі
```

### Тривимірні масиви
```asm
array3D db 2 dup(2 dup(2 dup(?)))  ; Масив 2x2x2
; Структура: 2 матриці, кожна 2x2
; Лінійне представлення 3D структури в пам'яті
```

### Використання оператора DUP
```asm
arrayDup1 db 5 dup(0)              ; П'ять нулів
arrayDup2 db 10 dup('0')           ; Десять ASCII символів '0'
arrayDup3 dw 3 dup(4 dup(?))       ; 3 групи по 4 неініціалізованих слова
```

---

## Процес компіляції та лінкування

### Компіляція програми:
```
TASM /zi datatype.asm
TLINK /v datatype.obj
```

### Запуск у DEBUG:
```
DEBUG datatype.exe
D DS:0000           ; Вивести сегмент даних
U CS:0000           ; Дизасемблювати сегмент коду
Q                   ; Вихід з DEBUG
```

---

## Команди аналізу у DEBUG

### Дослідження сегменту даних:
```
D DS:0000 001F      ; Вивести байти 0000h-001Fh
D DS:0020 003Fh     ; Вивести байти 0020h-003Fh
D DS:0040 005Fh     ; Вивести решту даних
```

### Дизасемблювання сегменту коду:
```
U CS:0000           ; Дизасемблювати з початку сегменту коду
```

### Дамп пам'яті з інтерпретацією:
```
G                   ; Go (виконати програму)
```

---

## Ключові поняття

### Директиви сегментів

**Визначення SEGMENT:**
```asm
sseg segment para stack 'stack'
    db 256 dup(?)
sseg ends
```

**Призначення:** Визначає сегмент стеку з 256 байтами

**Атрибути:**
- `para` - Вирівнювання параграфу (16-байтова межа)
- `stack` - Клас сегменту
- Рядок символів - Назва сегменту для лінкувальника

### Оголошення змінних

**Оголошення типу byte:**
```asm
byteVar db ?                ; Неініціалізована змінна
hexVar db 0Ah               ; Ініціалізація у шістнадцятковій системі
```

**Оголошення типу word:**
```asm
wordVar dw 1234h            ; 16-бітне слово
uninitWord dw ?             ; Неініціалізоване слово
```

**Оголошення типу double word:**
```asm
dwordVar dd 12345678h       ; 32-бітне значення
```

### Робота з рядками

```asm
stringVar db 'Hello, World!','$'
len db $-stringVar          ; Розрахунок довжини рядка
; $ представляє поточне зміщення
; $-stringVar дає довжину рядка
```

---

## Приклад планування пам'яті

### Організація сегментів:

```
Сегмент коду (CS:0000)
├── Мітка Begin
├── mov bx, dseg
├── mov ds, bx
├── mov ah, 4Ch
├── int 21h
└── (Кінець коду)

Сегмент даних (DS:0000)
├── 0000h: byteVar (1 байт, неініціалізований)
├── 0001h: hexVar (1 байт, значення: 0Ah)
├── 0002h: binVar (1 байт, значення: 0Ah)
├── 0003h: decVar (1 байт, значення: 65d)
├── 0004h: octVar (1 байт, значення: 041o)
├── 0005h: wordVar (2 байти, значення: 1234h)
├── 0007h: dwordVar (4 байти, значення: 12345678h)
├── 000Bh: uninitWord (2 байти, неініціалізований)
├── 000Dh: charVar (1 байт, значення: 'A'/41h)
├── 000Eh: stringVar (14 байт, "Hello, World!$")
├── 001Ch: len (1 байт, значення: 0Eh/14d)
├── 001Dh: array1 (5 байт, значення: 1,2,3,4,5)
├── 0022h: array2 (6 байт, значення: 0A, 00, 14, 00, 1E, 00)
├── 0028h: array3 (12 байт, 3 подвійних слова)
├── 0034h: array2D (6 байт, структура 2x3)
├── 003Ah: array3D (8 байт, структура 2x2x2)
├── 0042h: arrayDup1 (5 байт, всі нулі)
├── 0047h: arrayDup2 (10 байт, всі '0'/30h)
└── 0051h: arrayDup3 (24 байти, структура 3x4)

Сегмент стеку (SS:0000)
├── 256 байт простору стеку
└── (використовується для адрес повернення, локальних змінних)
```

---

## Аналіз скриншотів DEBUG

### Ключові моменти для спостереження:

1. **Початок сегменту даних:** Адреса першої змінної
2. **Межі змінних:** Точне розташування та розмір кожної змінної
3. **Шістнадцяткові значення:** Представлення чисел в пам'яті
4. **Представлення рядків:** ASCII символи в пам'яті
5. **Структура масивів:** Лінійне представлення багатовимірних масивів
6. **Неініціалізовані області:** Випадкові значення позначені з '?'

---

## Технічні примітки

### Розрахунки розмірів:

- **1D масив:** Розмір = Розмір_елемента × Кількість_елементів
- **2D масив:** Розмір = Розмір_елемента × Кількість_рядків × Кількість_стовпців
- **3D масив:** Розмір = Розмір_елемента × Глибина × Кількість_рядків × Кількість_стовпців

### Оператор DUP:

```asm
db 5 dup(0)         ; Створює 5 байт, кожен зі значенням 0
db 3 dup(4 dup(?))  ; Створює 3 групи, кожна з 4 неініціалізованих слів
```

### Префікси систем числення:

- `0Ah` або `0xA` - Шістнадцяткова (закінчується на h)
- `1010b` - Двійкова (закінчується на b)
- `65` - Десяткова (без суфікса)
- `041o` або `041q` - Вісімкова (закінчується на o або q)

---

## Структура проекту

```
assembly-data-types/
├── datatype.asm             ; Вихідний код
├── datatype.exe             ; Скомпільований виконуваний файл
├── datatype.obj             ; Об'єктний файл
├── debug_output.txt         ; Журнал сеансу DEBUG
├── memory_layout.txt        ; Аналіз сегменту даних
├── screenshots/
│   ├── code_disassembly.png
│   ├── data_segment.png
│   ├── array_layout.png
│   └── debug_session.png
├── README.md                ; Цей файл
└── report.pdf               ; Повна звіт лабораторної роботи
```

---

## Кроки компіляції

```bash
TASM /zi datatype.asm       ; Компіляція з інформацією для відлагодження
TLINK /v datatype.obj       ; Лінкування з інформацією для відлагодження
DEBUG datatype.exe          ; Запуск у відлагоджувачі
```

---

## Результати навчання

- Розуміння типів даних у асемблері та їх розмірів
- Знання організації пам'яті у сегментах даних
- Вміння працювати з оголошеннями масивів та багатовимірними масивами
- Розуміння різних систем числення у асемблері
- Навички відлагодження та аналізу пам'яті
- Знання оператора DUP та методів ініціалізації
- Досвід роботи з відлагоджувачем DEBUG
