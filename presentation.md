# AfriLang
## Mobile Money Domain-Specific Language (DSL) Compiler

**Course:** Compiler Construction / Programming Languages

**Student:** Umar-Faruq Salihu

**Registration Number:** 23/378/BSSE-M

**Institution:** International University of East Africa (IUEA)

---

# Project Overview

## What is AfriLang?

AfriLang is a Domain-Specific Language (DSL) developed for Mobile Money transactions.

It demonstrates the front-end phases of a compiler using:

- JFlex (Lexical Analysis)
- Java CUP (Syntax Analysis)
- Java

---

# Project Objectives

The project aims to:

- Design a simple DSL
- Build a lexical analyzer
- Build a parser
- Detect lexical errors
- Detect syntax errors
- Parse valid Mobile Money programs

---

# Technologies Used

- Java 21
- JFlex
- Java CUP
- VS Code
- Linux (Zorin OS)
- Git

---

# Project Structure

```
AfriLang
│
├── generated
│   ├── Lexer.java
│   ├── parser.java
│   └── sym.java
│
├── src
│   ├── AfriLang.flex
│   ├── AfriLang.cup
│   └── Main.java
│
├── tests
│
└── screenshots
```

---

# Compiler Architecture

```
Source Program
       │
       ▼
Lexical Analyzer (JFlex)
       │
       ▼
Tokens
       │
       ▼
Parser (Java CUP)
       │
       ▼
Syntax Checking
       │
       ▼
Valid Program / Error Message
```

---

# Lexical Analysis

The lexer performs tokenization.

It recognizes:

- Keywords
- Identifiers
- Numbers
- Strings
- Operators
- Symbols

Example:

```
deposit 1000 into Amina;
```

becomes

```
DEPOSIT
INT
INTO
ID
SEMI
```

---

# Parser

The parser checks whether the sequence of tokens follows the grammar.

Supported statements include:

- Customer declaration
- Deposit
- Withdraw
- Send
- Show balance
- If statements
- Arithmetic expressions

---

# Sample Program

```text
customer Amina balance = 500000;

deposit 100000 into Amina;

send 50000 from Amina to Kato;

withdraw 20000 from Amina;

show balance Amina;
```

---

# Test Cases

The project contains six test programs.

Test 1

✔ Valid program

Test 2

✔ Lexical error

Test 3

✔ Syntax error

Test 4

✔ Multiple transactions

Test 5

✔ Arithmetic expressions

Test 6

✔ If statement

---

# Lexical Error Example

Input

```text
deposit @1000 into Amina;
```

Output

```
Lexical error

Illegal character '@'
```

---

# Syntax Error Example

Input

```text
customer Amina balance = 500000

deposit 1000 into Amina;
```

Output

```
Syntax error

unexpected token
```

---

# Successful Execution

Output

```
customer declaration for Amina

deposit into Amina

send from Amina to Kato

withdraw from Amina

show balance for Amina

Program parsed successfully.
```

---

# Challenges Encountered

- Installing JFlex
- Configuring Java CUP
- Parser conflicts
- Connecting lexer and parser
- Grammar debugging
- Java compilation issues

---

# Solutions

- Installed JFlex successfully
- Used Java CUP to generate parser
- Corrected grammar rules
- Generated Lexer.java
- Successfully compiled the project
- Tested using six sample programs

---

# Skills Learned

- Compiler Design
- Lexical Analysis
- Parsing
- Context-Free Grammars
- Java Programming
- DSL Development
- Debugging

---

# Future Improvements

Future versions could include:

- Variables
- Loops
- Functions
- Semantic Analysis
- Symbol Table
- Code Generation
- GUI Interface

---

# Demonstration

Project demonstration:

- Compile lexer using JFlex
- Generate parser using Java CUP
- Compile Java files
- Run sample programs
- Display lexical and syntax errors

---

# Conclusion

AfriLang successfully demonstrates the front-end phases of a compiler.

The project performs:

- Lexical Analysis
- Syntax Analysis
- Error Detection
- Parsing of Mobile Money DSL programs

The project meets the intended objectives.

---

# Thank You

Questions?