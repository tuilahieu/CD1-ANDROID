class Student {
  int? id;
  String maSV;
  String hoTen;
  String ngaySinh;
  double diemCC;
  double diemGK;
  double diemCK;

  Student({
    this.id,
    required this.maSV,
    required this.hoTen,
    required this.ngaySinh,
    required this.diemCC,
    required this.diemGK,
    required this.diemCK,
  });

  double get diemTongKet => diemCC * 0.1 + diemGK * 0.3 + diemCK * 0.6;

  String get diemChu {
    double d = diemTongKet;
    if (d >= 8.5) return 'A';
    if (d >= 7.0) return 'B';
    if (d >= 5.5) return 'C';
    if (d >= 4.0) return 'D';
    return 'F';
  }

  double get diemTichLuy {
    switch (diemChu) {
      case 'A':
        return 4.0;
      case 'B':
        return 3.0;
      case 'C':
        return 2.0;
      case 'D':
        return 1.0;
      default:
        return 0.0;
    }
  }

  bool get duDieuKienDuThi => diemCC >= 5 && diemGK >= 3;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'maSV': maSV,
      'hoTen': hoTen,
      'ngaySinh': ngaySinh,
      'diemCC': diemCC,
      'diemGK': diemGK,
      'diemCK': diemCK,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      maSV: map['maSV'],
      hoTen: map['hoTen'],
      ngaySinh: map['ngaySinh'],
      diemCC: map['diemCC'],
      diemGK: map['diemGK'],
      diemCK: map['diemCK'],
    );
  }
}
