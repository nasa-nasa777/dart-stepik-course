import 'dart:io';

void main() {
  var n = int.parse(stdin.readLineSync() ?? '0');
  print(sum_numbers(n));
  print(sum_numbers(n, k: 2));
  print(sum_numbers(n, m: 3));
  print(sum_numbers(n, k: 2, m: 3));
}

int _pow(int x, int k) {
  var p = 1;
  for (var j = 0; j < k; j++) p *= x;
  return p;
}

int sum_numbers(int n, {int k = 1, int m = 1}) {
  var s = 0;
  for (var i = m; i <= n; i += m) s += _pow(i, k);
  return s;
}
