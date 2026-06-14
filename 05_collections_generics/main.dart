/// Chapter 5: Collections & Generics
/// Learn and practice Lists, Sets, Maps, Collection Operators, and Generic structures.

void main() {
  print('=== 1. Lists and Functional Methods ===');
  List<int> numbers = [1, 2, 3, 4, 5, 6];
  
  // Transform elements using map
  var squared = numbers.map((n) => n * n).toList();
  print('Squared: $squared');

  // Filter elements using where
  var evens = numbers.where((n) => n.isEven).toList();
  print('Evens: $evens');

  // Reduce/Fold
  int sum = numbers.reduce((value, element) => value + element);
  print('Sum: $sum');

  print('\n=== 2. Sets and Set Operations ===');
  var setA = {1, 2, 3, 4};
  var setB = {3, 4, 5, 6};

  print('Union: ${setA.union(setB)}');
  print('Intersection: ${setA.intersection(setB)}');
  print('Difference (A - B): ${setA.difference(setB)}');

  print('\n=== 3. Maps ===');
  var phoneBook = {
    'Alice': '555-0199',
    'Bob': '555-0102',
  };
  phoneBook['Charlie'] = '555-0143'; // Add
  
  phoneBook.forEach((name, phone) {
    print('$name -> $phone');
  });

  print('\n=== 4. Spread and Collection Operators ===');
  bool includePromo = true;
  var regularItems = ['Apples', 'Bananas'];
  
  var shoppingList = [
    'Milk',
    ...regularItems,
    if (includePromo) 'Free Cookie',
    for (var i = 1; i <= 3; i++) 'Promo Coupon #$i'
  ];
  print('Shopping List: $shoppingList');

  print('\n=== 5. Generics ===');
  // Generic Class Usage
  var stringStack = Stack<String>();
  stringStack.push('First');
  stringStack.push('Second');
  print('Popped from stringStack: ${stringStack.pop()}');
  print('Popped from stringStack: ${stringStack.pop()}');

  var intStack = Stack<int>();
  intStack.push(10);
  intStack.push(20);
  print('Popped from intStack: ${intStack.pop()}');

  print('\n=== Exercises ===');
  print('Solve the exercises below by uncommenting and implementing the missing parts.');
  runExercises();
}

// Generic Stack Class
class Stack<T> {
  final List<T> _storage = [];

  void push(T item) => _storage.add(item);
  
  T pop() {
    if (isEmpty) {
      throw StateError('Cannot pop from an empty stack');
    }
    return _storage.removeLast();
  }

  bool get isEmpty => _storage.isEmpty;

  @override
  String toString() => _storage.toString();
}

void runExercises() {
  // EXERCISE 1: Given a list of numbers, use collection operators (or list methods) 
  // to create a new list containing only the positive values multiplied by 10.
  /*
  // TODO: Uncomment and implement:
  var inputNumbers = [-10, 5, -3, 9, 0, 2];
  
  // List<int> processedNumbers = ...
  // print('Processed Numbers: $processedNumbers'); // Should print [50, 90, 20] (or 00 depending on handling 0)
  */

  // EXERCISE 2: Implement a generic class `Box<T>` that holds a private item of type `T`.
  // Provide a constructor, a getter `item` to retrieve the item, and a method `hasType<U>()`
  // that returns true if the item is of type `U`.
  /*
  // TODO: Uncomment and implement:
  class Box<T> {
    ...
  }

  var box = Box<String>('Dart Generics');
  print('Box item: ${box.item}');
  print('Is it a String? ${box.hasType<String>()}'); // Should print true
  print('Is it an int? ${box.hasType<int>()}');    // Should print false
  */
}
