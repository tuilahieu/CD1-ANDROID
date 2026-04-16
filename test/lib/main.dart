import 'package:flutter/material.dart';
import 'database/database_helper.dart';
import 'models/student.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quản lý điểm ITK13',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StudentScreen(),
    );
  }
}

class StudentScreen extends StatefulWidget {
  const StudentScreen({super.key});

  @override
  State<StudentScreen> createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  List<Student> students = [];

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  Future<void> loadStudents() async {
    students = DatabaseHelper.getStudents();
    setState(() {});
  }

  void showStudentDialog({Student? student}) {
    final maController = TextEditingController(text: student?.maSV ?? '');
    final tenController = TextEditingController(text: student?.hoTen ?? '');
    final nsController = TextEditingController(text: student?.ngaySinh ?? '');
    final ccController = TextEditingController(
      text: student?.diemCC.toString() ?? '',
    );
    final gkController = TextEditingController(
      text: student?.diemGK.toString() ?? '',
    );
    final ckController = TextEditingController(
      text: student?.diemCK.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(student == null ? 'Thêm sinh viên' : 'Sửa sinh viên'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: maController,
                decoration: const InputDecoration(labelText: 'Mã SV'),
              ),
              TextField(
                controller: tenController,
                decoration: const InputDecoration(labelText: 'Họ tên'),
              ),
              TextField(
                controller: nsController,
                decoration: const InputDecoration(labelText: 'Ngày sinh'),
              ),
              TextField(
                controller: ccController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Điểm CC'),
              ),
              TextField(
                controller: gkController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Điểm GK'),
              ),
              TextField(
                controller: ckController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Điểm CK'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Huỷ'),
          ),
          ElevatedButton(
            onPressed: () async {
              final newStudent = Student(
                id: student?.id,
                maSV: maController.text,
                hoTen: tenController.text,
                ngaySinh: nsController.text,
                diemCC: double.parse(ccController.text),
                diemGK: double.parse(gkController.text),
                diemCK: double.parse(ckController.text),
              );

              if (student == null) {
                await DatabaseHelper.insertStudent(newStudent);
              } else {
                await DatabaseHelper.updateStudent(
                  students.indexOf(student!),
                  newStudent,
                );
              }

              Navigator.pop(context);
              loadStudents();
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  int get soQuaMon => students.where((s) => s.diemTongKet >= 4).length;

  Student? get svMax {
    if (students.isEmpty) return null;
    students.sort((a, b) => b.diemTongKet.compareTo(a.diemTongKet));
    return students.first;
  }

  Student? get svMin {
    if (students.isEmpty) return null;
    students.sort((a, b) => a.diemTongKet.compareTo(b.diemTongKet));
    return students.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quản lý điểm ITK13')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.blue.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tổng SV: ${students.length}'),
                Text('Qua môn: $soQuaMon'),
                if (svMax != null)
                  Text(
                    'Cao nhất: ${svMax!.hoTen} (${svMax!.diemTongKet.toStringAsFixed(1)})',
                  ),
                if (svMin != null)
                  Text(
                    'Thấp nhất: ${svMin!.hoTen} (${svMin!.diemTongKet.toStringAsFixed(1)})',
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final s = students[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text('${s.hoTen} - ${s.maSV}'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ngày sinh: ${s.ngaySinh}'),
                        Text(
                          'Tổng kết: ${s.diemTongKet.toStringAsFixed(1)} | ${s.diemChu} | TL: ${s.diemTichLuy}',
                        ),
                        Text(
                          s.duDieuKienDuThi
                              ? 'Đủ điều kiện dự thi'
                              : 'Không đủ điều kiện dự thi',
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => showStudentDialog(student: s),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await DatabaseHelper.deleteStudent(index);
                            loadStudents();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showStudentDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
