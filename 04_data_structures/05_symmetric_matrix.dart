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
  var t = toks().map(int.parse).toList();
  var n = t[0];
  var ok = true;
  for (var i = 0; i < n; i++)
    for (var j = 0; j < n; j++)
      if (t[1 + i * n + j] != t[1 + j * n + i]) ok = false;
  print(ok ? 'YES' : 'NO');
}
