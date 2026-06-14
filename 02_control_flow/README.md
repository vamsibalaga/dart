# Chapter 2: Control Flow & Loops

Control flow dictates the execution path of a program. In Dart, this is managed using conditional statements, switches, loops, and control transfer statements.

---

## 1. Conditional Statements

### `if`, `else if`, and `else`
Dart evaluates conditionals using boolean expressions. Unlike some languages, Dart does not have implicit conversion to booleans (e.g., `1` is not `true`).
```dart
int score = 85;

if (score >= 90) {
  print('Grade: A');
} else if (score >= 80) {
  print('Grade: B');
} else {
  print('Grade: F');
}
```

### Ternary Operator
For simple conditional assignments, use the ternary operator `condition ? expr1 : expr2`.
```dart
bool isLoggedIn = true;
String status = isLoggedIn ? 'Welcome back!' : 'Please log in.';
```

---

## 2. Switch Statements & Expressions (Dart 3+)

Dart has a powerful pattern matching system in its `switch` statements and expressions.

### Switch Statements (Traditional)
Used to compare a single value against multiple constant values.
```dart
String grade = 'A';
switch (grade) {
  case 'A':
    print('Excellent!');
    break; // break is optional in newer Dart versions if the case has no fall-through
  case 'B':
    print('Good job!');
    break;
  default:
    print('Keep trying!');
}
```

### Switch Expressions (Dart 3+)
Returns a value directly. Every case must be exhaustive, and the default case is represented by `_`.
```dart
String grade = 'B';
String description = switch (grade) {
  'A' => 'Excellent!',
  'B' => 'Good job!',
  _ => 'Keep trying!'
};
print(description); // Good job!
```

---

## 3. Loops

Loops are used to execute a block of code repeatedly.

### Standard `for` Loop
Used when you know the number of iterations beforehand.
```dart
for (int i = 0; i < 5; i++) {
  print('Iteration $i');
}
```

### `for-in` Loop
Used to iterate over collections (Lists, Sets, etc.).
```dart
var fruits = ['apple', 'banana', 'orange'];
for (var fruit in fruits) {
  print(fruit);
}
```

### `while` Loop
Executes code as long as the condition remains true. The condition is evaluated *before* the loop body runs.
```dart
int count = 0;
while (count < 3) {
  print('Count: $count');
  count++;
}
```

### `do-while` Loop
Similar to the `while` loop, but the condition is evaluated *after* the loop body runs. This guarantees the body will run at least once.
```dart
int count = 0;
do {
  print('This will print at least once. Count: $count');
  count++;
} while (count < 0);
```

---

## 4. Loop Control: `break` and `continue`

- **`break`**: Immediately terminates the innermost enclosing loop.
- **`continue`**: Skips the rest of the current iteration and starts the next iteration of the loop.

```dart
for (int i = 1; i <= 5; i++) {
  if (i == 2) continue; // Skips 2
  if (i == 4) break;    // Stops the loop completely when i reaches 4
  print(i); // Output: 1, 3
}
```

---

## 5. Assertions

Use `assert(condition, message)` to disrupt normal execution during development if a boolean condition is false. Assertions do not run in production.
```dart
int age = -5;
assert(age >= 0, 'Age cannot be negative'); // Throws an error in debug mode
```
