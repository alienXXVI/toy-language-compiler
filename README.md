# Toy Language Compiler

## Description
This project implements the front-end of a compiler for a specific toy programming language. It performs lexical analysis to identify tokens and syntactic analysis to ensure the code follows the language's formal grammar rules. The compiler processes source files, reports syntax errors with line numbers, and stores variables in a symbol table for scope management.

## Technologies
-   **C11**
-   **Flex** (Fast Lexical Analyzer Generator)
-   **Bison** (GNU Parser Generator / Yacc-compatible)
-   **Make/GCC** (Build Tools)

## Features
-   **Lexical Analysis**: Tokenizes keywords, identifiers, operators, and literals using regular expressions.
-   **Syntactic Analysis**: Validates code structure against context-free grammar using an LALR parser.
 -   **Symbol Table Management**: Uses a custom Hash Table to store and retrieve identifier information efficiently.
-   **Abstract Syntax Tree (AST)**: Generates a tree representation of the source code to facilitate future semantic analysis.
-   **Error Reporting**: Provides descriptive error messages including the specific line where a violation occurred.

## How to Run

### Prerequisites

-   **Flex** and **Bison** installed on your system.
-   **GCC** compiler.
    

### Step-by-Step Execution

1.  **Generate Parser and Lexer**:
    ```
    bison -d src/analise_sintatica.y -o src/analise_sintatica.tab.c
    flex -o src/lex.yy.c src/analise_lexica.l
    
    ```
    
2.  **Compile the Project**:

    ```
    gcc src/analise_sintatica.tab.c src/lex.yy.c estruturas/hash_table.c estruturas/arvore.c -o compiler
    
    ```
    
3.  **Execute with a Source File**:

    ```
    ./compiler < arquivos_teste/fonte1.txt
    ```

## Project Structure

-   **`src/`**: Contains the core logic, including `analise_lexica.l` (Flex rules) and `analise_sintatica.y` (Bison grammar).
-   **`estruturas/`**: Custom data structures, such as `hash_table.c` for symbols and `arvore.c` for AST nodes.
-   **`arquivos_teste/`**: Sample source code files (`fonte1.txt`, `fonte2.txt`) used to validate the compiler.
-   **`RelatorioTecnico2.pdf`**: Detailed technical documentation regarding the implementation and language specifications.
- 
## What I Learned

-   **Language Specification**: Defining formal grammars using Backus-Naur Form (BNF).
-   **Automata Theory**: Practical application of Deterministic Finite Automata (DFA) through Flex.
-   **Tree Structures**: Managing complex memory allocation and pointers for dynamic Abstract Syntax Trees.
-   **Collision Handling**: Implementing and tuning hash functions for symbol table efficiency.


## Future Improvements
-   **Semantic Analysis**: Implement type checking and scope verification (e.g., ensuring variables are declared before use).
-   **Intermediate Code Generation**: Translate the AST into Three-Address Code (3AC) or LLVM IR.
-   **Optimization**: Add basic code optimization passes like constant folding or dead code elimination.






