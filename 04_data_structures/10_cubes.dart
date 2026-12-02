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
  var n = t[0], m = t[1];
  var a = t.sublist(2, 2 + n).toSet();
  var b = t.sublist(2 + n, 2 + n + m).toSet();
  for (var s in [a.intersection(b), a.difference(b), b.difference(a)]) {
    var l = s.toList()..sort();
    print(l.length);
    print(l.join(' '));
  }
}
