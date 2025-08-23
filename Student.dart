import 'dart:io';
import 'Person.dart';

class Student extends Person {
  String grade;
  double score;

  Student({
    required int id,
    required String name,
    required int age,
    required bool gender,
    required this.grade,
    required this.score,
  }) : super(id: id, name: name, age: age, gender: gender);

  static Student inputStudent() {
    int id;
    while (true) {
      stdout.write("Nhập ID: ");
      var input = stdin.readLineSync();
      if (input != null && int.tryParse(input) != null && int.parse(input) > 0) {
        id = int.parse(input);
        break;
      }
      print("ID không hợp lệ. Vui lòng nhập lại.");
    }

    String name;
    while (true) {
      stdout.write("Nhập tên: ");
      name = stdin.readLineSync() ?? '';
      if (name.trim().isNotEmpty) break;
      print("Tên không được để trống.");
    }

    int age;
    while (true) {
      stdout.write("Nhập tuổi: ");
      var input = stdin.readLineSync();
      if (input != null && int.tryParse(input) != null && int.parse(input) > 0) {
        age = int.parse(input);
        break;
      }
      print("Tuổi không hợp lệ.");
    }

    bool gender;
    while (true) {
      stdout.write("Nhập giới tính (nam/nữ): ");
      var input = stdin.readLineSync()?.trim().toLowerCase();
      if (input == 'nam') {
        gender = true;
        break;
      } else if (input == 'nữ' || input == 'nu') {
        gender = false;
        break;
      }
      print("Giới tính không hợp lệ.");
    }

    String grade;
    while (true) {
      stdout.write("Nhập lớp: ");
      grade = stdin.readLineSync() ?? '';
      if (grade.trim().isNotEmpty) break;
      print("Lớp không được để trống.");
    }

    double score;
    while (true) {
      stdout.write("Nhập điểm (0 - 10): ");
      var input = stdin.readLineSync();
      if (input != null && double.tryParse(input) != null) {
        score = double.parse(input);
        if (score >= 0 && score <= 10) break;
      }
      print("Điểm không hợp lệ.");
    }

    return Student(
      id: id,
      name: name,
      age: age,
      gender: gender,
      grade: grade,
      score: score,
    );
  }

  void infoStudent() {
    print("Mã SV: $id | Tên: $name | Tuổi: $age | Giới tính: ${gender ? 'Nam' : 'Nữ'} | Lớp: $grade | Điểm: $score");
  }
}
