/// Chapter 3: Functions
/// Learn and practice declaring and calling different types of functions.

void main() {
  print('=== 1. Basic and Arrow Functions ===');
  print('Sum of 5 and 3 (standard): ${sumStandard(5, 3)}');
  print('Sum of 5 and 3 (arrow): ${sumArrow(5, 3)}');

  print('\n=== 2. Optional Positional Parameters ===');
  print(greetPositional('Alice'));
  print(greetPositional('Bob', 'Good morning'));
  print(greetPositional('Charlie', 'Good evening', 'Mr.'));

  print('\n=== 3. Named Parameters ===');
  // Named parameters are highly readable because the names are explicitly stated
  describeUser(username: 'dev_dart', status: 'Active');
  describeUser(status: 'Offline', username: 'code_newbie', age: 19);

  print('\n=== 4. Functions as First-Class Citizens ===');
  // Assigning to a variable
  var operation = sumArrow;
  print('Operation call: ${operation(10, 20)}');

  // Passing a function to another function
  var list = ['Dart', 'Flutter', 'Javascript'];
  print('Transforming list using a custom function:');
  var transformedList = mapList(list, (String item) => item.toUpperCase());
  print(transformedList);

  print('\n=== 5. Closures ===');
  var multiplierBy3 = createMultiplier(3);
  var multiplierBy5 = createMultiplier(5);
  print('Multiplier by 3 of 4: ${multiplierBy3(4)}');
  print('Multiplier by 5 of 4: ${multiplierBy5(4)}');

  print('\n=== Exercises ===');
  print('Solve the exercises below by uncommenting and implementing the missing parts.');
  runExercises();
}

// 1. Basic function declaration
int sumStandard(int a, int b) {
  return a + b;
}

// Arrow function (shorthand)
int sumArrow(int a, int b) => a + b;

// 2. Function with optional positional parameters (default value for prefix)
String greetPositional(String name, [String? greeting, String prefix = '']) {
  String hello = greeting ?? 'Hello';
  String title = prefix.isNotEmpty ? '$prefix ' : '';
  return '$hello, $title$name!';
}

// 3. Function with named parameters (username is required, age is optional, status defaults to 'Pending')
void describeUser({
  required String username,
  int? age,
  String status = 'Pending',
}) {
  print('User: $username | Age: ${age ?? "N/A"} | Status: $status');
}

// 4. Higher-order function: accepts a Function parameter
List<String> mapList(List<String> input, String Function(String) transformer) {
  List<String> result = [];
  for (var item in input) {
    result.add(transformer(item));
  }
  return result;
}

// 5. Closure generator function
int Function(int) createMultiplier(int factor) {
  return (int number) => number * factor;
}

void runExercises() {
  // EXERCISE 1: Create a function `calculateVolume` that calculates the volume of a box.
  // It should take three named parameters: `length`, `width`, and `height`.
  // Make `length` and `width` required, and make `height` optional with a default value of 1.0.
  /*
  // TODO: Uncomment and implement:
  double calculateVolume(...) {
    ...
  }

  // Print results:
  print('Volume 1: ${calculateVolume(length: 5.0, width: 2.0)}'); // Should print 10.0
  print('Volume 2: ${calculateVolume(length: 5.0, width: 2.0, height: 3.0)}'); // Should print 30.0
  */

  // EXERCISE 2: Write a closure-based function `makeGreeter` that accepts a String prefix (like "Welcome")
  // and returns a function. The returned function should accept a name (String) and print "$prefix, $name!".
  /*
  // TODO: Uncomment and implement:
  Function makeGreeter(String prefix) {
    ...
  }

  var welcomeGreeter = makeGreeter('Welcome');
  welcomeGreeter('Alice'); // Should print: Welcome, Alice!
  */
}
