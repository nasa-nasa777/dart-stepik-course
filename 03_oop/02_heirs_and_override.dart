import 'heirs.dart';

void main() {
  var b = Bird('Ptica', 4);
  print(b);
  b.area = 'Vezde';
  b.winterFly = true;
  b.chirik_chirik();
  b.rename('Golub');
  b.display();

  var f = Fish('Kit', 56);
  f.squama = 'Norm';
  f.bul_bul();
  f.rename('Forel');
  f.display();

  var i = Insect('Gena', 1);
  i.wingCount = 4;
  i.ggggg();
  i.rename('NeGena');
  i.display();
}
