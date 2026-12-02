import 'dart:io';

void main() {
  var n = int.parse(stdin.readLineSync() ?? '0');
  print(sum_numbers(n));
}

int sum_numbers(int n) {
  var s = 0;
  for (var i = 1; i <= n; i++) s += i;
  return s;
}
