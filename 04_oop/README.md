# Chapter 4: Object-Oriented Programming (OOP)

Dart is an object-oriented language with classes and mixin-based inheritance. Every object is an instance of a class, and all classes descend from `Object` (except for nullable types).

---

## 1. Classes and Objects

A class is a blueprint for creating objects. It contains properties (instance variables) and methods (functions).
```dart
class Person {
  String name;
  int age;

  // Constructor with syntactic sugar
  Person(this.name, this.age);

  // Method
  void introduce() {
    print('Hi, I am $name and I am $age years old.');
  }
}

void main() {
  var person = Person('Alice', 25);
  person.introduce();
}
```

---

## 2. Constructors

Dart provides several types of constructors:

### Named Constructors
Used to define multiple constructors for a class.
```dart
class Point {
  double x, y;

  Point(this.x, this.y);

  // Named constructor
  Point.origin()
      : x = 0,
        y = 0; // Initializer list
}
```

### Redirecting Constructors
Redirects to another constructor in the same class.
```dart
class Point {
  double x, y;

  Point(this.x, this.y);

  // Redirects to main constructor
  Point.alongXAxis(double x) : this(x, 0);
}
```

### Factory Constructors
Use the `factory` keyword when implementing a constructor that doesn't always create a new instance of its class (e.g., returning a cached instance or a subtype).
```dart
class Logger {
  final String name;
  static final Map<String, Logger> _cache = {};

  // Factory constructor
  factory Logger(String name) {
    return _cache.putIfAbsent(name, () => Logger._internal(name));
  }

  // Private named constructor
  Logger._internal(this.name);
}
```

---

## 3. Encapsulation (Getters and Setters)

Dart does not have `public`, `protected`, or `private` keywords.
- **Private**: Libraries enforce privacy. A leading underscore `_` makes a variable or method private to its file/library.
- **Getters & Setters**: Special methods that provide read and write access to properties.

```dart
class BankAccount {
  double _balance = 0; // Private to this file

  // Getter
  double get balance => _balance;

  // Setter
  set balance(double amount) {
    if (amount >= 0) {
      _balance = amount;
    }
  }
}
```

---

## 4. Inheritance & Method Overriding

A class can inherit from another class using the `extends` keyword.
- Override methods with the `@override` annotation.
- Use `super` to refer to the superclass.

```dart
class Animal {
  void makeNoise() => print('Generic animal sound');
}

class Dog extends Animal {
  @override
  void makeNoise() {
    super.makeNoise(); // Call superclass method
    print('Woof!');
  }
}
```

---

## 5. Abstract Classes & Interfaces

### Abstract Classes
Cannot be instantiated directly. Used to define interface/contract blueprints.
```dart
abstract class Shape {
  double calculateArea(); // Abstract method (no body)
}
```

### Implicit Interfaces
Dart doesn't have an `interface` keyword. **Every class implicitly defines an interface** containing all the instance members of the class. You can implement any class using `implements`.
```dart
class Vehicle {
  void drive() => print('Driving');
}

class ToyCar implements Vehicle {
  // Must implement every method of Vehicle
  @override
  void drive() => print('Toy car rolling');
}
```

---

## 6. Mixins

Mixins are a way of reusing a class’s code in multiple class hierarchies. Define a mixin using the `mixin` keyword and apply it using `with`.
```mixin
mixin Flyer {
  void fly() => print('Flying high!');
}

class Bird extends Animal with Flyer {}
```

---

## 7. Extension Methods

Extension methods let you add functionality to existing libraries/types without inheriting from them.
```dart
extension StringExtensions on String {
  bool get isCapitalized => this.isNotEmpty && this[0] == this[0].toUpperCase();
}

void main() {
  print('hello'.isCapitalized); // false
  print('Hello'.isCapitalized); // true
}
```
