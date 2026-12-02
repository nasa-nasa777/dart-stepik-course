import 'dart:io';

void main() {
  var n = int.parse(stdin.readLineSync() ?? '0');
  print(factorial(n));
}

BigInt factorial(int n) {
  var r = BigInt.one;
  for (var i = 2; i <= n; i++) r *= BigInt.from(i);
  return r;
}
