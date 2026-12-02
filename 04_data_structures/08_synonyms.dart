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
  var L = lines().map((x) => x.trim()).where((x) => x.isNotEmpty).toList();
  var n = int.parse(L[0]);
  var d = <String, String>{};
  for (var i = 0; i < n; i++) {
    var a = L[1 + 2 * i], b = L[2 + 2 * i];
    d[a] = b;
    d[b] = a;
  }
  print(d[L[1 + 2 * n]] ?? 'Error');
}
