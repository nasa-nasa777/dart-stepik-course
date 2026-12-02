class Animal {
  String type;
  String name;
  int age;
  double weight = 0;
  bool isFly = false;
  bool isWalk = true;
  bool isSwim = false;

  Animal(this.type, this.name, this.age);

  String yn(bool v) => v ? 'Да' : 'Нет';

  void display() {
    print('Тип: $type, Имя: $name, Возраст: $age, Вес: $weight, '
        'Умеет летать: ${yn(isFly)}, Умеет ходить: ${yn(isWalk)}, Умеет плавать: ${yn(isSwim)}.');
  }

  @override
  String toString() => 'Тип: $type, Имя: $name, Возраст: $age, Вес: ${weight.toStringAsFixed(1)}, '
      'Умеет летать: ${yn(isFly)}, Умеет ходить: ${yn(isWalk)}, Умеет плавать: ${yn(isSwim)}.';

  void rename(String newName) => name = newName;
  void holiday(int k) => weight += 0.1 * k;
  int getAge() => age;
  void setAge(int newAge) => age = newAge;
}
