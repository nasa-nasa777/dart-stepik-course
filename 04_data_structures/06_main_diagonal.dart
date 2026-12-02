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

void main() {
  var n = int.parse(toks()[0]);
  for (var i = 0; i < n; i++) {
    print(List.generate(n, (j) => i == j ? 1 : (i > j ? 2 : 0)).join(' '));
  }
}
