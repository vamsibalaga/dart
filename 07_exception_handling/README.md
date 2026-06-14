# Chapter 7: Exception & Error Handling

Dart provides structured mechanisms to catch and handle exceptions and errors. This prevents your program from crashing when unexpected problems occur (such as lost network connections or invalid user inputs).

---

## 1. Exceptions vs. Errors

- **Exceptions**: Conditions that a reasonable program might want to catch. They represent expected failures (e.g., file not found, bad network state).
- **Errors**: Programmatic failures that represent bugs. You should fix these in code rather than catch them (e.g., `RangeError`, `NullThrownError`, `OutOfMemoryError`).

---

## 2. Throwing Exceptions

In Dart, you can throw any non-null object as an exception. However, it is highly recommended to throw objects that implement the built-in `Exception` or `Error` classes.
```dart
void setAge(int age) {
  if (age < 0) {
    throw ArgumentError('Age cannot be negative'); // Throwing a standard Error
  }
}
```

---

## 3. Catching Exceptions

Use `try-catch` blocks to capture exceptions.

- **`on`**: Specifying the exception type to handle. Use this when you care about the exception type.
- **`catch`**: Catching the exception object and optional stack trace.
- **`finally`**: A block that always runs, whether an exception was thrown or not. Used for cleanup.

```dart
try {
  int result = 10 ~/ 0; // Integer division by zero
} on UnsupportedError {
  print('Cannot divide by zero!');
} catch (e, stackTrace) {
  print('Something else went wrong: $e');
  print('Stack trace: $stackTrace');
} finally {
  print('This block always runs.');
}
```

---

## 4. Rethrow

If you catch an exception but want to let it propagate up the call stack after performing some local handling (like logging), use the `rethrow` keyword.
```dart
void processTransaction() {
  try {
    chargeCreditCard();
  } catch (e) {
    logError(e);
    rethrow; // Sends the original exception up to the caller
  }
}
```

---

## 5. Custom Exceptions

To create a custom exception, create a class that implements the `Exception` interface. It is good practice to override the `toString()` method to provide a clear error message.
```dart
class InsufficientFundsException implements Exception {
  final double amountAttempted;
  final double currentBalance;

  InsufficientFundsException(this.amountAttempted, this.currentBalance);

  @override
  String toString() {
    return 'InsufficientFundsException: Attempted to withdraw \$$amountAttempted, but balance is only \$$currentBalance.';
  }
}
```
You can throw this custom exception just like any other:
```dart
void withdraw(double amount) {
  if (amount > balance) {
    throw InsufficientFundsException(amount, balance);
  }
}
```
