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
  var m = 0, c = 0;
  for (var x in t) {
    if (x == 0) break;
    if (x > m) {
      m = x;
      c = 1;
    } else if (x == m) {
      c++;
    }
  }
  print(c);
}
