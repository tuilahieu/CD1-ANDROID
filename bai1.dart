import 'dart:io';

class Student {
  String name;
  String id;
  double chuyenCan;
  double thuongXuyen;
  double giuaKy;

  Student(this.name, this.id, this.chuyenCan, this.thuongXuyen, this.giuaKy);

  double tinhDiemTongKet() {
    return chuyenCan * 0.1 + thuongXuyen * 0.2 + giuaKy * 0.7;
  }

  // Xét qua môn
  String xetQuaMon() {
    double dtb = tinhDiemTongKet();
    if (dtb >= 5) {
      return "Qua môn";
    } else {
      return "Trượt";
    }
  }

  // In thông tin
  void inThongTin() {
    print("\n--- Thông tin sinh viên ---");
    print("Họ tên: $name");
    print("Mã SV: $id");
    print("Điểm tổng kết: ${tinhDiemTongKet().toStringAsFixed(2)}");
    print("Kết quả: ${xetQuaMon()}");
  }
}

void main() {
  print("Nhập họ tên:");
  String name = stdin.readLineSync()!;

  print("Nhập mã sinh viên:");
  String id = stdin.readLineSync()!;

  print("Nhập điểm chuyên cần:");
  double cc = double.parse(stdin.readLineSync()!);

  print("Nhập điểm thường xuyên:");
  double tx = double.parse(stdin.readLineSync()!);

  print("Nhập điểm giữa kỳ:");
  double gk = double.parse(stdin.readLineSync()!);

  // Tạo object
  Student sv = Student(name, id, cc, tx, gk);

  // In kết quả
  sv.inThongTin();
}
