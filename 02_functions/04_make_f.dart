import 'dart:io';

void main() {
  var op = stdin.readLineSync();
  var a = int.parse(stdin.readLineSync() ?? '0');
  var b = int.parse(stdin.readLineSync() ?? '0');
  var f = make_f(op);
  if (f is Function)
    print(f(a, b));
  else
    print('is not a Function!');
}

dynamic make_f(String? op) {
  return (int a, int b) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        return b == 0 ? 'Error' : a / b;
    }
    return 'Error';
  };
}
