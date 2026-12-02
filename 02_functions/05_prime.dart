import 'dart:io';

void main() {
  var a = int.parse(stdin.readLineSync() ?? '0');
  var b = int.parse(stdin.readLineSync() ?? '0');
  var c = int.parse(stdin.readLineSync() ?? '0');
  simple(a);
  simple(b);
  simple(c);
}

void simple(int n) {
  var prime = n >= 2;
  for (var i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      prime = false;
      break;
    }
  }
  print(prime ? 'YES' : 'NO');
}
