/// Chapter 4: Object-Oriented Programming (OOP)
/// Learn and practice classes, encapsulation, inheritance, mixins, and extensions.

void main() {
  print('=== 1. Classes, Fields, and Constructors ===');
  // Using default constructor
  var car1 = Car('Tesla', 'Model 3', 2022);
  car1.showDetails();

  // Using named constructor
  var car2 = Car.electric('Nissan', 'Leaf');
  car2.showDetails();

  print('\n=== 2. Encapsulation: Private Fields & Getters/Setters ===');
  var account = BankAccount('John Doe');
  account.deposit(250.0);
  print('Account Owner: ${account.owner}');
  print('Account Balance: \$${account.balance}');
  
  // Try to set invalid balance using setter
  account.balance = -50.0; // prints warning
  print('Balance after invalid set: \$${account.balance}');
  
  account.balance = 500.0;
  print('Balance after valid set: \$${account.balance}');

  print('\n=== 3. Inheritance & Method Overriding ===');
  var myDog = Dog('Buddy');
  myDog.makeSound();

  print('\n=== 4. Abstract Classes & Interfaces ===');
  var circle = Circle(5.0);
  print('Circle area: ${circle.area.toStringAsFixed(2)}');
  circle.draw();

  // Implicit Interface Implementation
  var printer = LaserPrinter();
  printer.printDocument('Report.pdf');

  print('\n=== 5. Mixins ===');
  var superHero = SuperHero('Clark Kent');
  superHero.fly();
  superHero.swim();

  print('\n=== 6. Extension Methods ===');
  String word = 'dart';
  print('Original: $word');
  print('Capitalized: ${word.capitalize()}');

  print('\n=== Exercises ===');
  print('Solve the exercises below by uncommenting and implementing the missing parts.');
  runExercises();
}

// 1. Basic Class & Constructors
class Car {
  String brand;
  String model;
  int year;

  // Syntactic sugar constructor
  Car(this.brand, this.model, this.year);

  // Named constructor with default year and initializer list
  Car.electric(String brand, String model)
      : this.brand = brand,
        this.model = model,
        this.year = 2026 {
    print('Electric car initialized');
  }

  void showDetails() {
    print('$year $brand $model');
  }
}

// 2. Encapsulation
class BankAccount {
  final String owner;
  double _balance = 0.0; // Private property (prefixed with underscore)

  BankAccount(this.owner);

  // Getter
  double get balance => _balance;

  // Setter
  set balance(double amount) {
    if (amount >= 0) {
      _balance = amount;
    } else {
      print('Warning: Cannot set a negative balance!');
    }
  }

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }
}

// 3. Inheritance
class Animal {
  final String name;
  Animal(this.name);

  void makeSound() {
    print('Some generic animal sound');
  }
}

class Dog extends Animal {
  // Call super constructor
  Dog(String name) : super(name);

  @override
  void makeSound() {
    print('$name says: Woof! Woof!');
  }
}

// 4. Abstract Class
abstract class Shape {
  double get area; // Abstract getter
  void draw();     // Abstract method
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);

  @override
  double get area => 3.14159 * radius * radius;

  @override
  void draw() {
    print('Drawing a Circle with radius $radius');
  }
}

// Interface demo using class implementation
class Printer {
  void printDocument(String content) {
    print('Printing: $content');
  }
}

// LaserPrinter implements the implicit interface of Printer
class LaserPrinter implements Printer {
  @override
  void printDocument(String content) {
    print('[Laser Mode] Preparing print queue...');
    print('[Laser Mode] Outputting content: $content');
  }
}

// 5. Mixins
mixin Flyer {
  void fly() => print('Flying through the air!');
}

mixin Swimmer {
  void swim() => print('Swimming through the water!');
}

class SuperHero with Flyer, Swimmer {
  final String name;
  SuperHero(this.name);
}

// 6. Extension Methods
extension StringExtensions on String {
  String capitalize() {
    if (this.isEmpty) return this;
    return this[0].toUpperCase() + this.substring(1);
  }
}

void runExercises() {
  // EXERCISE 1: Create a class `Rectangle` with private fields `_width` and `_height`.
  // Add a constructor that takes both parameters.
  // Add getters and setters for both. The setters should throw an ArgumentError or print a message
  // if the set value is less than or equal to 0.
  // Add a getter `area` that returns width * height.
  /*
  // TODO: Uncomment and implement:
  class Rectangle {
    ...
  }

  var rect = Rectangle(4.0, 5.0);
  print('Rectangle Area: ${rect.area}'); // Should be 20
  rect.width = -2; // Should show validation warning/error
  */

  // EXERCISE 2: Define a mixin `Logger` that has a method `log(String msg)` which prints '[LOG] $msg'.
  // Create a class `Database` that uses this mixin. Inside `Database`, create a method `saveData(String data)`
  // that calls the inherited `log` method with the message 'Saving data: $data'.
  /*
  // TODO: Uncomment and implement:
  mixin Logger {
    ...
  }

  class Database with Logger {
    ...
  }

  var db = Database();
  db.saveData('User Profile Info'); // Should print: [LOG] Saving data: User Profile Info
  */
}
