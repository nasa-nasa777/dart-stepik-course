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
  var a = t.sublist(1, 1 + t[0]);
  for (var i = 0; i + 1 < a.length; i += 2) {
    var x = a[i];
    a[i] = a[i + 1];
    a[i + 1] = x;
  }
  for (var x in a) print(x);
}
