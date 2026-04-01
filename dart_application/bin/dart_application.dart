import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:characters/characters.dart';


enum Smileface {
  tired("\u{1f616}" ,"Батарейка села, режим энергосбережения (усталость)", 1),
  angry("\u{1f621}" ,"Лучше не подходи сегодня (злость)", 2),
  shocked("\u{1f631}", "Что это за код? Кто это написал?! (паника)", 3),
  mysterious("\u{1f61a}", "Сегодня на загадочном (странность)", 4),
  thinking("\u{1f914}" ,"Быть или не быть, вот в чем вопрос (задумчивость)", 5),
  chill("\u{1f60e}" ,"Расслаблен, как кот на солнце (расслабленность)", 6),
  productive("\u{1f4aa}" ,"Код пишется сам собой, я машина (продуктивность)", 7),
  lucky("\u{1f911}" ,"Поймал удачу за хвост! (везение)", 8),
  superHappy("\u{1f680}" ,"Просто космос! Взлетаем! (счастье)", 9),
  party("\u{1f973}", "Время праздновать, когда сдал все практосы (праздничность)!", 10);

  final String emodzi;
  final String description;
  final int point;

  const Smileface(this.emodzi, this.description, this.point);
}

void main() {
  var random = Random();
  print("Введите свое имя:");
  String? name = stdin.readLineSync(encoding: utf8);
  int random_index = random.nextInt(10);
  Smileface smile = Smileface.values[random_index];
  print("Привет $name! Твое настроение: ${smile.emodzi} ${smile.description} (энергия: ${smile.point}/10)");
  print("");
  print("Юникод вашего эмодзи: U+${smile.emodzi.runes.first.toRadixString(16).toUpperCase()}");
  print("Хотите глянуть сложные эмодзи? (да/нет):");
  String choice = stdin.readLineSync(encoding: utf8) ?? "";
  if (choice.isEmpty) {
    print("Вы ничего не ввели");
  }
  if (choice == "да") {
    print("Введите комбинацию эмодзи:");
    String emodzi_combination = stdin.readLineSync(encoding: utf8) ?? "";
    print('''Анализ строки "$emodzi_combination"''');
    print("16 битных единиц: ${emodzi_combination.length}");
    print("Кодовых точек: ${emodzi_combination.runes.length}");
    print("Реальных символов: ${emodzi_combination.characters.length}");

    print("Подробный вывод юникода:");
    int count = 0;
    for (var rune in emodzi_combination.runes) {
      count++;
      print("Символ $count: ${String.fromCharCode(rune)}  ->  U+${rune.toRadixString(16).toUpperCase()}");
    }
    print("Хорошего дня");
  }

  else if (choice == "нет") {
    print("Хорошего дня");
  }

  else if (choice.isNotEmpty){
    print("Пишите да или нет");
  }
}
