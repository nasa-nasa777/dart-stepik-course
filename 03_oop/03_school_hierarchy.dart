// В Dart нет множественного наследования классов,
// поэтому роли описаны через mixin (аналог множественного наследования).

class Human {}

mixin EmployeeRole on Human {}
mixin ManagementRole on Human {}
mixin TeacherRole on Human {}

class Employee extends Human with EmployeeRole {}
class Student extends Human {}
class Parrent extends Human {}
class Visitor extends Human {}

class JuniorSchoolStudent extends Student {}
class MiddleSchoolStudent extends Student {}
class HighSchoolStudent extends Student {}

class Management extends Employee with ManagementRole {}
class Teacher extends Employee with TeacherRole {}
class Cleaner extends Employee {}
class Sequrity extends Employee {}

class Director extends Management {}

// Завуч — одновременно учитель и представитель менеджерского состава
class HeadTeacher extends Employee with ManagementRole, TeacherRole {}

void main() {
  var h = HeadTeacher();
  print(h is TeacherRole); // true
  print(h is ManagementRole); // true
  print(h is Employee); // true
}
