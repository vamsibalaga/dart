/// Chapter 1: Variables, Data Types & Operators
/// Learn and practice the basics of Dart variables, types, and null safety.

void main() {
  print('=== 1. Variables and Explicit vs Implicit Types ===');
  
  // Implicitly typed (type inferred)
  var name = 'Alice';
  // name = 42; // Un-commenting this line will cause a compilation error
  print('name: $name, type: ${name.runtimeType}');
  
  // Explicitly typed
  int age = 25;
  double height = 1.75;
  bool isStudent = true;
  print('age: $age, height: ${height}m, isStudent: $isStudent');

  print('\n=== 2. Mutability: final vs const ===');
  
  final DateTime now = DateTime.now(); // Set at runtime
  const double gravity = 9.81;        // Set at compile-time
  print('Current time (final): $now');
  print('Gravity (const): $gravity');

  print('\n=== 3. Dynamic Type ===');
  
  dynamic flexibleVar = 'Hello';
  print('flexibleVar: $flexibleVar, type: ${flexibleVar.runtimeType}');
  flexibleVar = 100;
  print('flexibleVar: $flexibleVar, type: ${flexibleVar.runtimeType}');
  flexibleVar = false;
  print('flexibleVar: $flexibleVar, type: ${flexibleVar.runtimeType}');

  print('\n=== 4. Null Safety & Operators ===');
  
  String? nullableString; // Defaults to null
  print('nullableString is: $nullableString');

  // Null coalescing operator (??)
  String userDisplayName = nullableString ?? 'Guest User';
  print('Display Name: $userDisplayName');

  // Null-aware assignment (??=)
  double? price;
  price ??= 19.99;
  print('Price: $price');
  price ??= 29.99; // Won't change because price is already 19.99
  print('Price after second ??: $price');

  // Null-aware access (?.)
  String? description;
  print('Description length: ${description?.length}'); // Prints null, doesn't crash

  // Type testing (is, is!)
  num number = 42.5;
  if (number is double) {
    print('$number is a double');
  }
  if (number is! int) {
    print('$number is NOT an integer');
  }

  print('\n=== Exercises ===');
  print('Solve the exercises below by uncommenting and implementing the missing parts.');
  runExercises();
}

void runExercises() {
  // EXERCISE 1: Declare a final variable containing your name, an int containing your age, 
  // and a nullable String containing your favorite movie.
  // Print them using string interpolation.
  
  /*
  // TODO: Uncomment and complete:
  final String myName = ...;
  int myAge = ...;
  String? favMovie = ...;
  print('My name is $myName, I am $myAge years old, and my favorite movie is ${favMovie ?? "unknown"}.');
  */

  // EXERCISE 2: Use a null-aware operator to assign a default value to the variable below,
  // then double the number and print it.
  /*
  // TODO: Uncomment and complete:
  int? optionalNumber;
  int number = optionalNumber ?? ...;
  print('Doubled number: ${number * 2}');
  */
}
