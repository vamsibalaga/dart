# Chapter 6: Asynchronous Programming

Dart is single-threaded, but it supports asynchronous programming using an **Event Loop**. This allows your program to perform tasks (like fetching database data or reading a file) without freezing the main execution line.

---

## 1. The Event Loop

Dart utilizes an event loop to run code. The event loop consists of two queues:
1. **Microtask Queue**: Internal, high-priority tasks (rarely used directly by developers).
2. **Event Queue**: External events like I/O, timers, user gestures, and futures.

---

## 2. Futures

A `Future<T>` represents an asynchronous operation that will eventually complete with a value of type `T` or with an error.

### states of a Future:
- **Uncompleted**: The async operation is still running.
- **Completed with Value**: The operation finished successfully.
- **Completed with Error**: The operation failed.

### `async` and `await`
The `async` and `await` keywords provide a clean, synchronous-looking syntax for working with futures.
- Any function that uses `await` must be marked with `async`.
- `await` pauses execution of the enclosing function until the future completes.

```dart
Future<String> fetchUserData() async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 2));
  return 'User ID: 12345';
}

void main() async {
  print('Fetching data...');
  String data = await fetchUserData();
  print(data);
}
```

---

## 3. Error Handling with Futures

To handle errors in asynchronous code, wrap your `await` calls in a `try-catch` block, or use `.catchError()` on the Future object.

### Using `try-catch` (Recommended)
```dart
Future<void> loadProfile() async {
  try {
    String data = await fetchUserData();
    print(data);
  } catch (error) {
    print('Failed to load profile: $error');
  }
}
```

### Using `.catchError()`
```dart
fetchUserData()
  .then((data) => print(data))
  .catchError((error) => print('Error: $error'));
```

---

## 4. Streams

While a `Future` returns a single value asynchronously, a `Stream` can emit multiple values over time (e.g., chat messages, sensor readings, or data loading progress chunks).

### Listening to a Stream
You consume a stream by subscribing to it using `listen()` or a `await for` loop.
```dart
void listenToStream(Stream<int> stream) async {
  await for (var value in stream) {
    print('Received: $value');
  }
}
```

### Stream Types
1. **Single-Subscription Stream**: Only allows one listener. If you try to listen to it twice, an exception is thrown. Used for sequence-based data like file downloads.
2. **Broadcast Stream**: Allows multiple listeners. Used for events like user clicks or chat messages. Convert a stream using `.asBroadcastStream()`.

---

## 5. Async Generators (`async*` and `yield`)

You can generate a stream of values using the `async*` keyword combined with `yield`.
```dart
Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i; // Emit the value to the stream
  }
}
```
Notice that `yield` acts like `return`, but instead of terminating the function, it keeps it alive to produce more values.
