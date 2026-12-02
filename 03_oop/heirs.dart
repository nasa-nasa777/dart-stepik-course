import 'animal.dart';

class Bird extends Animal {
  String area = '';
  bool winterFly = false;

  Bird(String name, int age) : super('Bird', name, age) {
    isFly = true;
  }

  void chirik_chirik() => print('Chirik-Chirik');

  @override
  void display() {
    print('I am Bird');
    super.display();
    print('Зона обитания: $area, Улетает зимовать: ${yn(winterFly)}');
  }
}

class Fish extends Animal {
  String squama = '';
  bool upStreamSwim = false;

  Fish(String name, int age) : super('Fish', name, age) {
    isSwim = true;
    isWalk = false;
  }

  void bul_bul() => print('Bul-bul');

  @override
  void display() {
    print('I am Fish');
    super.display();
    print('Тип чешуи: $squama, Плавает против течения: ${yn(upStreamSwim)}');
  }
}

class Insect extends Animal {
  int wingCount = 0;
  bool likeJesus = false;

  Insect(String name, int age) : super('Insect', name, age) {
    isWalk = true;
  }

  void ggggg() => print('Ggggg');

  @override
  void display() {
    print('I am Insect');
    super.display();
    print('Количество крыльев: $wingCount, Ходит по воде: ${yn(likeJesus)}');
  }
}
