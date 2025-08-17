import 'dart:io';
import 'Person.dart';

class Student extends Person {
  String? grade;
  int? Score;

  Student({
    required super.id,
    required super.age,
    required super.name,
    required String? grade,
    required int? Score,
    required super.gender,
  });

  static Student inputStudent() {
    print("Nhập ID: ");
    int id = int.parse(stdin.readLineSync()!);
    if (id <= 0) {
      print("ID không hợp lệ, vui lòng nhập lại.");
    }
    print("Nhập tên: ");
    String name = stdin.readLineSync()!;
    if (name.isEmpty) {
      print("Tên không được để trống, vui lòng nhập lại.");
    }
    print("Nhập tuổi: ");
    int age = int.parse(stdin.readLineSync()!);
    if (age <= 0) {
      print("Tuổi không hợp lệ, vui lòng nhập lại.");
    }
    print("Nhập giới tính: ");
    bool gender = bool.parse(stdin.readLineSync()!.trim().toLowerCase());
    if (gender == "nam") {
      gender = true;
    } else if (gender == "nữ" || gender == "nu") {
      gender = false;
    } else {
      print("Giới tính không hợp lệ, vui lòng nhập lại.");
    }
    String? grade = stdin.readLineSync();
    print("Nhập điểm: ");
    int? Score = int.tryParse(stdin.readLineSync()!);
    if (Score == null || Score < 0 || Score > 10) {
      print("Điểm không hợp lệ, vui lòng nhập lại.");
    }

    return Student(
      id: id,
      name: name,
      age: age,
      gender: gender,
      grade: grade,
      Score: Score,
    );
  }

  void infoStudent() {
    print(
      "Mã sinh viên: $id || Tên: $name Tuổi: $age || Giới tính: ${gender ? "Nam" : "Nữ"} || Lớp: $grade || Điểm: $Score",
    );
  }
}
