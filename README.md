# DART PROGRAMMING WORKSPACE

This workspace is a self-paced learning project designed to master the fundamentals and advanced concepts of the Dart programming language.

---

## 📋 General Details

* **Created**: June 14, 2026
* **Author**: Antigravity AI (Google DeepMind)
* **Language/Platform**: Dart SDK 3.x
* **Purpose**: Comprehensive topic-wise notes, executable examples, and hands-on exercises for learning Dart.

---

## 🚀 Highlights of Covered Topics

Below is a summary of the chapters and key concepts covered in this workspace:

### 1. Variables, Data Types & Operators ([01_variables_data_types](file:///f:/Antigravity/Projects/Dart/01_variables_data_types))
* **Implicit & Explicit Typing**: Type inference using `var` vs static type annotations.
* **Mutability**: Runtime-constant variables (`final`) vs compile-time constants (`const`).
* **Dynamic Types**: Flexible dynamic typing using `dynamic`.
* **Sound Null Safety**: Nullable types (`?`), late initialization (`late`), and null-aware operators (`??`, `??=`, `?.`, `!`).
* **Core Operators**: Arithmetic, relational, logical, and type test (`is`, `is!`, `as`) operators.

### 2. Control Flow & Loops ([02_control_flow](file:///f:/Antigravity/Projects/Dart/02_control_flow))
* **Conditionals**: `if-else` blocks and ternary operations.
* **Pattern Matching (Dart 3+)**: Traditional `switch` statements and type-safe Switch Expressions.
* **Loops**: Standard `for`, collection-based `for-in`, conditional `while`, and guaranteed run `do-while` loops.
* **Loop Control**: Skipping iterations with `continue` and terminating loops with `break`.

### 3. Functions ([03_functions](file:///f:/Antigravity/Projects/Dart/03_functions))
* **Declarations**: Return types, code blocks, and shorthand Arrow syntax (`=>`).
* **Parameters**: Positional parameters, optional positional parameters (`[]`), and named parameters (`{}`) with default values and the `required` modifier.
* **First-Class Functions**: Passing, returning, and assigning functions to variables.
* **Closures & Scope**: Lexical scoping rules and function state capture (closures).

### 4. Object-Oriented Programming (OOP) ([04_oop](file:///f:/Antigravity/Projects/Dart/04_oop))
* **Constructors**: Parameterized, named, redirecting, and factory (caching/singleton) constructors.
* **Encapsulation**: File-private encapsulation (`_`) and custom Getters & Setters.
* **Inheritance & Polymorphism**: Class extension (`extends`), method overriding (`@override`), and accessing superclasses (`super`).
* **Abstract Classes & Interfaces**: Creating interface definitions, abstract methods, and implementing implicit class interfaces (`implements`).
* **Mixins**: Sharing behaviors across classes using the `mixin` and `with` keywords.
* **Extension Methods**: Adding functionality to existing APIs without subclassing.

### 5. Collections & Generics ([05_collections_generics](file:///f:/Antigravity/Projects/Dart/05_collections_generics))
* **Collections**: List, Set, and Map operations and manipulations.
* **Advanced Methods**: Functional operations including `map`, `where`, and `reduce`.
* **Collection Operators**: Spread operators (`...`, `...?`), collection `if`, and collection `for` blocks.
* **Generics**: Defining type-safe generic classes and methods using `<T>` with optional bounding (`extends`).

### 6. Asynchronous Programming ([06_async_programming](file:///f:/Antigravity/Projects/Dart/06_async_programming))
* **Futures**: Single async operations using `async` and `await`.
* **Async Error Handling**: Using `try-catch` blocks and `.catchError()` for async operations.
* **Streams**: Multiple async values over time, single vs broadcast subscriptions, and listening with `await for`.
* **Generators**: Generating async stream outputs using `async*` and `yield`.

### 7. Exception & Error Handling ([07_exception_handling](file:///f:/Antigravity/Projects/Dart/07_exception_handling))
* **Exceptions vs Errors**: Intended runtime exception capture vs structural programmer bugs.
* **Try-Catch Block**: Catching specific exception types (`on Type`) and retrieving stack traces (`catch (e, s)`).
* **Rethrow & Finally**: Propagating exceptions upwards and utilizing guaranteed cleanup code blocks (`finally`).
* **Custom Exceptions**: Creating custom class structures implementing `Exception`.

---

## 🛠️ Verification Commands

You can run any chapter's examples from this directory using the Dart CLI:
```powershell
dart run 01_variables_data_types/main.dart
dart run 02_control_flow/main.dart
dart run 03_functions/main.dart
dart run 04_oop/main.dart
dart run 05_collections_generics/main.dart
dart run 06_async_programming/main.dart
dart run 07_exception_handling/main.dart
```
