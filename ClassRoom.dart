import 'Student.dart';
import 'Teacher.dart';

class Classroom {
  int id;
  String name;
  List<Student> students = [];
  Teacher? teacher;

  Classroom({required this.id, required this.name});

  void addStudent(Student student) {
    students.add(student);
  }

  void assignTeacher(Teacher teacher) {
    this.teacher = teacher;
  }

  void displayClassInfo() {
    print("\n--- Lớp: $name (ID: $id) ---");
    if (teacher != null) {
      print("Giáo viên phụ trách:");
      teacher!.infoTeacher();
    } else {
      print("Chưa có giáo viên phụ trách.");
    }

    if (students.isNotEmpty) {
      print("\nDanh sách học sinh:");
      for (var student in students) {
        student.infoStudent();
      }

      double avg = students.map((e) => e.score).reduce((a, b) => a + b) / students.length;
      print("\n=> Điểm trung bình lớp: ${avg.toStringAsFixed(2)}");
    } else {
      print("Chưa có học sinh trong lớp.");
    }
  }
}
