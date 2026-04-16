import 'package:hive_flutter/hive_flutter.dart';
import '../models/student.dart';

class DatabaseHelper {
  static const String boxName = 'students_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  static Box get _box => Hive.box(boxName);

  static Future<void> insertStudent(Student student) async {
    await _box.add(student.toMap());
  }

  static List<Student> getStudents() {
    return _box.values
        .map((e) => Student.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> updateStudent(int index, Student student) async {
    await _box.putAt(index, student.toMap());
  }

  static Future<void> deleteStudent(int index) async {
    await _box.deleteAt(index);
  }
}
