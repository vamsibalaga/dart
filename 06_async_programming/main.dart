/// Chapter 6: Asynchronous Programming
/// Learn and practice Futures, async/await, Streams, and async generators.

void main() async {
  print('=== 1. Futures and async/await ===');
  print('Program started.');
  
  // Calling an async function and awaiting its result
  String status = await checkServerStatus();
  print('Status: $status');
  
  print('\n=== 2. Asynchronous Error Handling ===');
  try {
    print('Attempting to fetch API data...');
    String data = await fetchApiData(shouldFail: true);
    print('Data: $data');
  } catch (error) {
    print('Caught error: $error');
  }

  print('\n=== 3. Streams & async* Generators ===');
  print('Creating stream...');
  Stream<int> numStream = numberGenerator(3);
  
  print('Listening to stream:');
  await for (int val in numStream) {
    print('Stream emitted: $val');
  }
  print('Stream finished.');

  print('\n=== Exercises ===');
  print('Solve the exercises below by uncommenting and implementing the missing parts.');
  await runExercises();
}

// 1. Simulating a delay with Future.delayed
Future<String> checkServerStatus() async {
  // Simulate checking server status (takes 1.5 seconds)
  await Future.delayed(Duration(milliseconds: 1500));
  return 'Online (v3.0.1)';
}

// 2. Simulating failure in a Future
Future<String> fetchApiData({required bool shouldFail}) async {
  await Future.delayed(Duration(seconds: 1));
  if (shouldFail) {
    throw Exception('Connection timed out. API server is down.');
  }
  return '{"userId": 1, "name": "Jane"}';
}

// 3. Generating a Stream
Stream<int> numberGenerator(int maxCount) async* {
  for (int i = 1; i <= maxCount; i++) {
    await Future.delayed(Duration(milliseconds: 500)); // wait 0.5s
    yield i; // Emit i to the subscriber
  }
}

Future<void> runExercises() async {
  // EXERCISE 1: Write an async function `fetchWeather(String city)` that returns a String:
  // "Sunny, 25°C" if the city is "London", or "Rainy, 15°C" if it is "Seattle".
  // For any other city, simulate a lookup error by throwing an exception: 'City not found'.
  // Ensure the method takes 1 second to execute. Await the call and catch any potential error.
  /*
  // TODO: Uncomment and implement:
  Future<String> fetchWeather(String city) async {
    ...
  }

  // Test calls:
  try {
    print(await fetchWeather('London'));
    print(await fetchWeather('Paris')); // Should trigger the exception
  } catch (e) {
    print('Error caught in Exercise 1: $e');
  }
  */

  // EXERCISE 2: Write an async generator function `countDown(int from)` that yields integers counting down
  // from `from` to 1. Each emission should wait for 400 milliseconds.
  // Consume it using `await for` inside this method.
  /*
  // TODO: Uncomment and implement:
  Stream<int> countDown(int from) async* {
    ...
  }

  print('Starting countdown:');
  // await for (var val in countDown(5)) { ... }
  */
}
