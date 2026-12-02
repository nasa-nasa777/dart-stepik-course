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
  var n = t[0], k = t[1];
  var s = List.filled(n, 'I');
  for (var i = 0; i < k; i++) {
    for (var j = t[2 + 2 * i]; j <= t[3 + 2 * i]; j++) s[j - 1] = '.';
  }
  print(s.join());
}
