import 'dart:io';

List<String> lines() {
  var r = <String>[];
  while (true) {
    var l = stdin.readLineSync();
    if (l == null) break;
    r.add(l);
  }
  return r;
}

List<String> toks() =>
    lines().join(' ').split(RegExp(r'\s+')).where((x) => x.isNotEmpty).toList();

void area(int a, int b, int c) => print(2 * (a * b + b * c + a * c));

void main() {
  var t = toks().map(int.parse).toList();
  area(t[0], t[1], t[2]);
}
