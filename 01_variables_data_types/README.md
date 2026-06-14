# Chapter 1: Variables, Data Types & Operators

In Dart, everything is an object, including numbers, functions, and `null`. This chapter covers how variables are declared, the built-in data types, null safety, and operators.

---

## 1. Declaring Variables

Dart supports both type inference and explicit type annotations.

### `var` (Type Inference)
When you declare a variable using `var`, Dart automatically infers its type based on the initial value. Once inferred, the type is fixed (statically typed).
```dart
var name = 'Dart'; // Inferred as String
// name = 42; // Error: A value of type 'int' can't be assigned to a variable of type 'String'.
```

### Explicit Types
You can explicitly define the type of a variable. This makes the code self-documenting and enforces strict type checking.
```dart
String name = 'Dart';
int age = 10;
double version = 3.0;
bool isAwesome = true;
```

---

## 2. Mutability: `final` vs `const`

If you don't intend to change a variable's value, use `final` or `const` instead of `var` or an explicit type.

| Feature | `final` | `const` |
|---|---|---|
| **Value set** | Once at runtime | At compile-time |
| **Usage** | For values known only when the program runs (e.g., API response, current time) | For values known before compilation (e.g., math constants, configuration values) |
| **Class fields** | Can be instance variables | Must be static class variables (`static const`) |

```dart
final timeNow = DateTime.now(); // Allowed: value is calculated at runtime.
// const compileTimeNow = DateTime.now(); // Error: must be a compile-time constant.

const pi = 3.14159; // Allowed: compile-time constant.
```

---

## 3. Dynamic Typing: `dynamic`

If you need a variable's type to be flexible and change at runtime, use the `dynamic` type. Avoid overusing it, as it disables static type safety.
```dart
dynamic value = 'Hello';
value = 123; // Allowed!
value = true; // Allowed!
```

---

## 4. Sound Null Safety

Dart has sound null safety, meaning variables are non-nullable by default. They cannot contain `null` unless you explicitly say so.

### Nullable Types (`?`)
To allow a variable to hold `null`, append a `?` to its type.
```dart
String? nickname; // Can be a String or null (defaults to null)
```

### The `late` Keyword
Use `late` to declare a non-nullable variable that will be initialized after its declaration. If you read a `late` variable before initializing it, a runtime error occurs.
```dart
late String description;

void main() {
  description = 'Dart is cool!';
  print(description);
}
```

### Null-Aware Operators
- **Null-Assertion Operator (`!`)**: Casts a nullable expression to a non-nullable type. Throws a runtime error if the value is null.
  ```dart
  String? name;
  // print(name!.length); // Throws exception because name is null
  ```
- **Null-Coalescing Operator (`??`)**: Returns the left-hand expression if it is not null; otherwise, evaluates and returns the right-hand expression.
  ```dart
  String? name;
  String displayName = name ?? 'Guest'; // 'Guest'
  ```
- **Null-Aware Assignment (`??=`)**: Assigns a value to a variable only if that variable is currently null.
  ```dart
  double? price;
  price ??= 10.0; // price is now 10.0
  ```
- **Null-Aware Access (`?.`)**: Accesses a property or method only if the object is not null. Returns `null` otherwise.
  ```dart
  String? name;
  int? len = name?.length; // len will be null instead of throwing an error
  ```

---

## 5. Built-in Data Types

- **Numbers**: `int` (integer values) and `double` (64-bit double-precision floating-point numbers). Both inherit from `num`.
- **Strings**: UTF-16 code units. Can be single or double-quoted. Support string interpolation (`$variable` or `${expression}`).
- **Booleans**: `bool` (only `true` and `false`).
- **Lists**: Ordered groups of objects (equivalent to arrays).
- **Sets**: Unordered collections of unique items.
- **Maps**: Key-value pairs.

---

## 6. Basic Operators

- **Arithmetic**: `+`, `-`, `*`, `/` (returns double), `~/` (integer division, returns int), `%` (modulo).
- **Relational**: `==`, `!=`, `>`, `<`, `>=`, `<=`.
- **Type Test Operators**:
  - `is`: True if the object has the specified type.
  - `is!`: True if the object does not have the specified type.
  - `as`: Typecast (throws an error if casting is invalid).
- **Logical**: `!`, `&&`, `||`.
