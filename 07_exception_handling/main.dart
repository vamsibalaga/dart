/// Chapter 7: Exception & Error Handling
/// Learn and practice how to throw and catch exceptions, use finally blocks, and create custom exceptions.

void main() {
  print('=== 1. Standard try-on-catch-finally ===');
  divideNumbers(10, 0);
  print('-------------------------------------');
  divideNumbers(10, 2);

  print('\n=== 2. Rethrowing Exceptions ===');
  try {
    performDatabaseOperation();
  } catch (e) {
    print('Main received rethrown exception: $e');
  }

  print('\n=== 3. Custom Exceptions ===');
  try {
    processPayment(-25.0);
  } on NegativePaymentException catch (e) {
    print('Error: $e');
  }

  print('\n=== Exercises ===');
  print('Solve the exercises below by uncommenting and implementing the missing parts.');
  runExercises();
}

// 1. Division method demonstrating try, on, catch, and finally
void divideNumbers(int a, int b) {
  try {
    print('Result of $a ~/ $b: ${a ~/ b}');
  } on UnsupportedError {
    print('Specific Handler: Cannot divide by zero.');
  } catch (e, stackTrace) {
    print('Generic Handler: Something else went wrong: $e');
    print('Stack Trace: $stackTrace');
  } finally {
    print('Cleanup: Division execution attempt complete.');
  }
}

// 2. Demonstration of rethrow
void performDatabaseOperation() {
  try {
    throw Exception('Lost database server connection.');
  } catch (e) {
    print('Logged database error locally: $e');
    rethrow; // Pass exception up to main()
  }
}

// 3. Custom Exception Class
class NegativePaymentException implements Exception {
  final double amount;
  NegativePaymentException(this.amount);

  @override
  String toString() {
    return 'NegativePaymentException: Payment amount cannot be negative. Value: \$$amount';
  }
}

void processPayment(double amount) {
  if (amount < 0) {
    throw NegativePaymentException(amount);
  }
  print('Processing payment of \$$amount...');
}

void runExercises() {
  // EXERCISE 1: Write a function `parseAgeString(String input)` that tries to parse a String into an int
  // using `int.parse(input)`. Catch `FormatException` and return `-1` if parsing fails.
  /*
  // TODO: Uncomment and implement:
  int parseAgeString(String input) {
    ...
  }

  print('Parsed 25: ${parseAgeString("25")}');   // Should print 25
  print('Parsed abc: ${parseAgeString("abc")}');  // Should print -1
  */

  // EXERCISE 2: Define a custom exception class `InvalidEmailException` containing the invalid email String.
  // Override `toString()` to display a helpful message. Write a function `verifyEmail(String email)` 
  // that throws `InvalidEmailException` if the email does not contain '@'. 
  // Call `verifyEmail('invalid-email.com')` inside a try-catch block and print the exception.
  /*
  // TODO: Uncomment and implement:
  class InvalidEmailException implements Exception {
    ...
  }

  void verifyEmail(String email) {
    ...
  }

  try {
    verifyEmail('test-at-gmail.com');
  } catch (e) {
    print('Caught custom exception: $e');
  }
  */
}
