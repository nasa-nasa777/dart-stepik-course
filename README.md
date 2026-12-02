# Основы Dart — решения курса Stepik

Курс: [iOS, Android или кроссплатформенность? Основы Dart](https://stepik.org/course/127625/promo)
Прогресс: 602 / 602 баллов, 65 / 65 шагов.

Задание ROS (ВСК-2), дисциплина «Разработка приложений для мобильных устройств на Flutter/Dart».

## Структура

| Папка | Тема |
|---|---|
| `01_basics` | Переменные, ветвление, циклы |
| `02_functions` | Функции: позиционные, необязательные и именованные параметры, функции высшего порядка |
| `03_oop` | ООП: класс Animal, наследники Bird/Fish/Insect, иерархия школы (mixin), «Стратегия» |
| `04_data_structures` | Списки, матрицы, Map, Set |
| `05_flutter` | Форма регистрации, авторизация через Firebase, компоновка виджетов |

## Запуск

```bash
dart run 01_basics/01_hello_world.dart
echo -e "10\n15\n2" | dart run 01_basics/03_purchase_cost.dart
```

Файлы из `05_flutter` — это `lib/main.dart` для отдельного Flutter-проекта (`flutter create app`, затем заменить `lib/main.dart`).
