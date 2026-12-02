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
  var l = List.generate(t[0], (i) => i);
  l.insert(t[1], t[2]);
  print(l.join(' '));
}
