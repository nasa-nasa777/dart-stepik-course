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
  var L = lines();
  var n = int.parse(L[0].trim());
  var q = <String>[];
  for (var i = 1; i <= n && i < L.length; i++) {
    var s = L[i].trim();
    if (s.startsWith('push ')) {
      q.add(s.substring(5));
    } else if (s == 'pop' && q.isNotEmpty) {
      print('воспроизводится ${q.removeAt(0)}');
    }
  }
  print(q.join(' '));
}
