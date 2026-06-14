# Chapter 3: Functions

Functions are self-contained blocks of code that perform a specific task. Dart is a true object-oriented language, so even functions are objects and have a type (`Function`).

---

## 1. Declaring Functions

A basic function declaration has a return type, name, list of parameters in parentheses, and a body.
If you don't specify a return type, the function implicitly returns `dynamic`.
```dart
int add(int a, int b) {
  return a + b;
}
```

### Arrow Syntax (`=>`)
For functions that contain only one expression, you can use arrow syntax as a shorthand. The expression is evaluated and returned automatically.
```dart
int add(int a, int b) => a + b;
```

---

## 2. Parameters

Dart functions support positional and named parameters, both of which can be optional or have default values.

### Positional Parameters
By default, parameters are positional and required.
```dart
void greet(String name, String message) {
  print('$name says: $message');
}
// Called as: greet('Alice', 'Hello!');
```

### Optional Positional Parameters (`[]`)
You can make positional parameters optional by wrapping them in square brackets `[]`. Optional positional parameters must go at the end of the parameter list. If no value is provided, they default to `null` (unless a default value is specified).
```dart
void greet(String name, [String? message, String prefix = 'Mr.']) {
  print('Hello, $prefix $name. Message: ${message ?? "None"}');
}
// Called as: greet('Bob');
// Called as: greet('Bob', 'How are you?');
// Called as: greet('Bob', 'How are you?', 'Dr.');
```

### Named Parameters (`{}`)
Named parameters are optional by default unless marked with the `required` keyword. They are enclosed in curly braces `{}`. When calling a function with named parameters, you use the parameter name followed by a colon.
```dart
void printUserDetails({required String username, int? age, String country = 'USA'}) {
  print('Username: $username, Age: ${age ?? "Unknown"}, Country: $country');
}
// Called as: printUserDetails(username: 'alice123', age: 30);
// Called as: printUserDetails(country: 'Canada', username: 'bob99');
```

---

## 3. First-Class Functions

In Dart, functions are first-class objects. This means:
1. You can assign a function to a variable.
2. You can pass a function as an argument to another function (higher-order functions).
3. You can return a function from another function.

```dart
// Assigning a function to a variable
var logger = (String msg) => print('LOG: $msg');

// Passing a function to another function
void processInput(String input, Function action) {
  action(input);
}
```

---

## 4. Anonymous Functions (Lambdas/Closures)

An anonymous function is a function without a name. It is defined using parentheses and a body.
```dart
var fruits = ['apple', 'banana', 'orange'];
fruits.forEach((fruit) {
  print('Fruit: $fruit');
});
```

---

## 5. Lexical Scope & Closures

### Lexical Scope
Dart is lexically scoped, meaning the scope of variables is determined statically by the layout of the code (curly braces `{}`). You can see variables declared in outer scopes from inner blocks.

### Closures
A closure is a function object that has access to variables in its lexical scope, even when the function is used outside of its original scope.
```dart
Function makeAdder(num addBy) {
  return (num i) => addBy + i;
}

void main() {
  var add2 = makeAdder(2);
  var add4 = makeAdder(4);

  print(add2(3)); // Prints 5
  print(add4(3)); // Prints 7
}
```
In the example above, `add2` is a closure that remembers the value of `addBy` (which is `2`) even after `makeAdder` has finished executing.
