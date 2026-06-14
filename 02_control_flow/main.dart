/// Chapter 2: Control Flow & Loops
/// Learn and practice how to control the flow of execution in Dart.

void main() {
  print('=== 1. Conditional Statements (if/else and Ternary) ===');
  
  int temperature = 32;
  
  if (temperature > 30) {
    print("It's hot outside!");
  } else if (temperature < 15) {
    print("It's cold outside!");
  } else {
    print("It's pleasant.");
  }
  
  // Ternary assignment
  bool isRaining = true;
  String advice = isRaining ? "Take an umbrella" : "No need for an umbrella";
  print('Advice: $advice');

  print('\n=== 2. Switch Statements and Switch Expressions ===');
  
  // Traditional Switch
  String weatherCode = 'R';
  switch (weatherCode) {
    case 'S':
      print('Sunny');
      break;
    case 'R':
      print('Rainy');
      break;
    case 'C':
      print('Cloudy');
      break;
    default:
      print('Unknown weather');
  }

  // Dart 3+ Switch Expression
  String code = 'C';
  String weatherText = switch (code) {
    'S' => 'Sunny Weather',
    'R' => 'Rainy Weather',
    'C' => 'Cloudy Weather',
    _ => 'Unknown Weather Condition' // default case required for exhaustiveness
  };
  print('Weather: $weatherText');

  print('\n=== 3. Loops (for, for-in, while, do-while) ===');
  
  // Classic for loop
  print('Counting 1 to 3 with standard for-loop:');
  for (int i = 1; i <= 3; i++) {
    print(i);
  }

  // for-in loop
  print('Iterating over a list:');
  var colors = ['red', 'green', 'blue'];
  for (var color in colors) {
    print(color);
  }

  // while loop
  print('Countdown with while-loop:');
  int countdown = 3;
  while (countdown > 0) {
    print(countdown);
    countdown--;
  }

  // do-while loop
  print('do-while loop example:');
  int number = 10;
  do {
    print('Executed once even if condition is false. number: $number');
    number++;
  } while (number < 10);

  print('\n=== 4. Break and Continue ===');
  
  print('Skips 3, stops at 6:');
  for (int i = 1; i <= 10; i++) {
    if (i == 3) {
      continue; // Skip the rest of the loop block for i = 3
    }
    if (i == 6) {
      break; // Terminate the loop when i is 6
    }
    print(i);
  }

  print('\n=== Exercises ===');
  print('Solve the exercises below by uncommenting and implementing the missing parts.');
  runExercises();
}

void runExercises() {
  // EXERCISE 1: Write a program that prints numbers from 1 to 15.
  // But for multiples of 3 print "Fizz" instead of the number,
  // for multiples of 5 print "Buzz", and for multiples of both print "FizzBuzz".
  /*
  // TODO: Uncomment and complete:
  for (int i = 1; i <= 15; i++) {
    // Write your logic here
  }
  */

  // EXERCISE 2: Convert the following if-else structure into a Dart 3 Switch Expression.
  /*
  // TODO: Uncomment and complete:
  int statusCode = 404;
  
  // Change this to a switch expression:
  String statusMessage;
  if (statusCode == 200) {
    statusMessage = 'OK';
  } else if (statusCode == 400) {
    statusMessage = 'Bad Request';
  } else if (statusCode == 404) {
    statusMessage = 'Not Found';
  } else if (statusCode == 500) {
    statusMessage = 'Internal Server Error';
  } else {
    statusMessage = 'Unknown Status';
  }
  
  // String statusMessage = switch(statusCode) { ... };
  // print('Status Message: $statusMessage');
  */
}
