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
  for (var i = 1; i <= n; i++) {
    var p = L[i].split(RegExp(r'\s+'));
    for (var c in p.sublist(1)) d[c] = p[0];
  }
  var m = int.parse(L[n + 1]);
  for (var i = 0; i < m; i++) print(d[L[n + 2 + i]] ?? 'Not found');
}
