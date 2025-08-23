import 'Student.dart';
import 'Teacher.dart';
import 'ClassRoom.dart';
import 'dart:io';
void main() {
  List<Student> allStudents = [];
  List<Teacher> allTeachers = [];
  List<Classroom> allClassrooms = [];

  while (true) {
    print("\n===== QUẢN LÝ TRƯỜNG HỌC =====");
    print("1. Thêm học sinh");
    print("2. Thêm giáo viên");
    print("3. Tạo lớp học");
    print("4. Thêm học sinh vào lớp");
    print("5. Gán giáo viên cho lớp");
    print("6. Hiển thị thông tin lớp học");
    print("0. Thoát");
    stdout.write("Chọn chức năng: ");
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        var student = Student.inputStudent();
        allStudents.add(student);
        break;
      case 2:
        var teacher = Teacher.inputTeacher();
        allTeachers.add(teacher);
        break;
      case 3:
        stdout.write("Nhập ID lớp: ");
        int id = int.parse(stdin.readLineSync()!);
        stdout.write("Nhập tên lớp: ");
        String name = stdin.readLineSync()!;
        allClassrooms.add(Classroom(id: id, name: name));
        break;
      case 4:
        print("Danh sách lớp:");
        for (int i = 0; i < allClassrooms.length; i++) {
          print("${i + 1}. ${allClassrooms[i].name}");
        }
        stdout.write("Chọn lớp: ");
        int classIndex = int.parse(stdin.readLineSync()!) - 1;

        print("Danh sách học sinh:");
        for (int i = 0; i < allStudents.length; i++) {
          print("${i + 1}. ${allStudents[i].name}");
        }
        stdout.write("Chọn học sinh: ");
        int studentIndex = int.parse(stdin.readLineSync()!) - 1;

        allClassrooms[classIndex].addStudent(allStudents[studentIndex]);
        break;
      case 5:
        print("Danh sách lớp:");
        for (int i = 0; i < allClassrooms.length; i++) {
          print("${i + 1}. ${allClassrooms[i].name}");
        }
        stdout.write("Chọn lớp: ");
        int classIndex = int.parse(stdin.readLineSync()!) - 1;

        print("Danh sách giáo viên:");
        for (int i = 0; i < allTeachers.length; i++) {
          print("${i + 1}. ${allTeachers[i].name}");
        }
        stdout.write("Chọn giáo viên: ");
        int teacherIndex = int.parse(stdin.readLineSync()!) - 1;

        allClassrooms[classIndex].assignTeacher(allTeachers[teacherIndex]);
        break;
      case 6:
        for (var classroom in allClassrooms) {
          classroom.displayClassInfo();
        }
        break;
      case 0:
        print("Thoát chương trình.");
        return;
      default:
        print("Lựa chọn không hợp lệ!");
    }
  }
}
