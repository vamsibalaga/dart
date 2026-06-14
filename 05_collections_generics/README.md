# Chapter 5: Collections & Generics

Dart provides built-in collections to group related items: Lists, Sets, and Maps. Generics allow you to write reusable, type-safe code that works with different types.

---

## 1. Lists

A `List` is an ordered collection of elements.

### Basic Operations
```dart
var fruits = ['apple', 'banana'];
fruits.add('cherry');
fruits.addAll(['date', 'elderberry']);
fruits.remove('banana');
print(fruits[0]); // apple
```

### Advanced List Methods
- **`map`**: Transforms each element in the list. Returns an `Iterable`.
  ```dart
  var numbers = [1, 2, 3];
  var doubled = numbers.map((n) => n * 2).toList(); // [2, 4, 6]
  ```
- **`where`**: Filters elements based on a condition.
  ```dart
  var even = numbers.where((n) => n.isEven).toList(); // [2]
  ```
- **`any`**: Returns true if at least one element satisfies the condition.
  ```dart
  bool hasNegative = numbers.any((n) => n < 0); // false
  ```
- **`every`**: Returns true if all elements satisfy the condition.
  ```dart
  bool allPositive = numbers.every((n) => n > 0); // true
  ```
- **`reduce` / `fold`**: Combines elements into a single value.
  ```dart
  int sum = numbers.reduce((value, element) => value + element); // 6
  ```

---

## 2. Sets

A `Set` is an unordered collection of unique elements. It does not allow duplicates.
```dart
var colors = {'red', 'green', 'blue'};
colors.add('red'); // Duplicate is ignored!
print(colors.length); // 3
```

### Set Operations
- **`intersection`**: Elements common to both sets.
- **`union`**: All elements from both sets combined.
- **`difference`**: Elements in the first set but not in the second.

---

## 3. Maps

A `Map` represents key-value pairs. Keys must be unique.
```dart
var capitals = {
  'USA': 'Washington D.C.',
  'UK': 'London',
  'Japan': 'Tokyo'
};

capitals['France'] = 'Paris'; // Add new key-value pair
print(capitals['USA']); // Washington D.C.
```

---

## 4. Collection Operators

Dart provides features like spread operators and collection-control structures to build lists dynamically.

### Spread Operator (`...` and `...?`)
Inserts all elements of one collection into another.
```dart
var list1 = [1, 2];
var list2 = [0, ...list1, 3]; // [0, 1, 2, 3]

List<int>? nullableList;
var list3 = [0, ...?nullableList, 3]; // [0, 3] (does not crash)
```

### Collection `if` and `for`
Allows using conditionals and loops inside collection literals.
```dart
bool isAdmin = true;
var navigation = [
  'Home',
  'Profile',
  if (isAdmin) 'Admin Panel'
];

var integers = [1, 2, 3];
var stringIntegers = [
  'zero',
  for (var i in integers) 'number $i'
]; // ['zero', 'number 1', 'number 2', 'number 3']
```

---

## 5. Generics

Generics are used for type safety and code reuse. By using `<T>` (where `T` represents a type), you design classes and methods that can work with any data type.

### Generic Classes
```dart
class Box<T> {
  T value;
  Box(this.value);

  T getValue() => value;
}

void main() {
  var intBox = Box<int>(123);
  var stringBox = Box<String>('Hello');
}
```

### Generic Methods
```dart
T getFirst<T>(List<T> list) {
  return list.first;
}
```

### Restricting the Generic Type (`extends`)
You can restrict what types can be passed to a generic class using `extends`.
```dart
// Only classes that inherit from 'num' can be used
class MathUtils<T extends num> {
  T value;
  MathUtils(this.value);
}
```
