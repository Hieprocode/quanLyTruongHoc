import 'dart:io';
import 'Person.dart';

class Teacher extends Person {
  String subject;
  double salary;

  Teacher({
    required int id,
    required String name,
    required int age,
    required bool gender,
    required this.subject,
    required this.salary,
  }) : super(id: id, name: name, age: age, gender: gender);

  static Teacher inputTeacher() {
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

    String subject;
    while (true) {
      stdout.write("Nhập môn giảng dạy: ");
      subject = stdin.readLineSync() ?? '';
      if (subject.trim().isNotEmpty) break;
      print("Môn học không được để trống.");
    }

    double salary;
    while (true) {
      stdout.write("Nhập lương: ");
      var input = stdin.readLineSync();
      if (input != null && double.tryParse(input) != null) {
        salary = double.parse(input);
        if (salary >= 0) break;
      }
      print("Lương không hợp lệ.");
    }

    return Teacher(
      id: id,
      name: name,
      age: age,
      gender: gender,
      subject: subject,
      salary: salary,
    );
  }

  void infoTeacher() {
    print("Mã GV: $id | Tên: $name | Tuổi: $age | Giới tính: ${gender ? 'Nam' : 'Nữ'} | Môn: $subject | Lương: $salary");
  }
}
