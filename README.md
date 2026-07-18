# AfriLang

## Mobile Money Compiler

AfriLang is a Domain Specific Language (DSL) for Mobile Money operations.

### Features

- Customer declaration
- Deposit
- Withdraw
- Send money
- Show balance
- If statements
- Arithmetic expressions
- Lexical error detection
- Syntax error detection

## Technologies

- Java
- JFlex
- Java CUP

## Compilation

```bash
jflex -d generated src/AfriLang.flex

java -jar /usr/share/java/cup.jar \
-expect 1 \
-parser parser \
-symbols sym \
-destdir generated \
src/AfriLang.cup

javac -cp ".:/usr/share/java/cup.jar:/usr/share/java/cup_runtime.jar" generated/*.java src/Main.java
```

## Running

```bash
java -cp ".:generated:src:/usr/share/java/cup.jar:/usr/share/java/cup_runtime.jar" Main tests/test1.afri
```