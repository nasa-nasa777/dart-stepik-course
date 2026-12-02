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
  var y = int.parse(toks()[0]);
  print((y % 4 == 0 && y % 100 != 0) || y % 400 == 0 ? 'Yes' : 'No');
}
