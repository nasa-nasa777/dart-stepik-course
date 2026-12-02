import 'animal.dart';

void main() {
  var a = Animal('Краб', 'Себастьян', 10);
  a.display();
  a.weight = 2.3;
  a.isFly = false;
  a.isWalk = true;
  a.isSwim = true;
  print(a);
  a.rename('Крабище');
  a.holiday(3);
  print(a);
  print(a.getAge());
  a.setAge(4);
  print(a);
}
