import 'dart:io';
import 'Person.dart';

class Teacher extends Person {
  String? subject;
  double? salary;

  Teacher({
    required super.id,
    required super.age,
    required super.name,
    required super.gender,
    required String? subject,
    required double? salary,
  });

  static Teacher inputTeacher() {
    print("Nhập ID: ");
    int? id = int.parse(stdin.readLineSync()!);
    if (id <= 0) {
      print("ID không hợp lệ, vui lòng nhập lại.");
    }
    print("Nhập tên: ");
    String? name = stdin.readLineSync()!;
    if (name.isEmpty) {
      print("Tên không được để trống, vui lòng nhập lại.");
    }
    print("Nhập tuổi: ");
    int? age = int.parse(stdin.readLineSync()!);
    if (age <= 0) {
      print("Tuổi không hợp lệ, vui lòng nhập lại.");
    }
    print("Nhập giới tính: ");
    bool? gender = bool.parse(stdin.readLineSync()!.trim().toLowerCase());
    if (gender == "nam") {
      gender = true;
    } else if (gender == "nữ" || gender == "nu") {
      gender = false;
    } else {
      print("Giới tính không hợp lệ, vui lòng nhập lại.");
    }

    print("Nhập môn học: ");
    String? subject = stdin.readLineSync();
    if (subject == null || subject.isEmpty) {
      print("Môn học không được để trống, vui lòng nhập lại.");
    }
    print("Nhập lương: ");
    double? salary = double.tryParse(stdin.readLineSync()!);
    if (salary == null || salary < 0) {
      print("Lương không hợp lệ, vui lòng nhập lại.");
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
    print(
      "Mã giảng viên: $id || Tên: $name Tuổi: $age || Giới tính: ${gender ? "Nam" : "Nữ"} || Môn học: $subject || Lương: $salary",
    );
  }
}
