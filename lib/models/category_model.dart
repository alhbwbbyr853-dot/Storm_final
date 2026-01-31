class CategoryModel {
  final int id; // المعرف رقم صحيح
  final String titleAr;
  final String titleEn;
  final String image;

  CategoryModel({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.image,
  });

  // تحويل البيانات من Firestore (حيث الـ ID يكون نص) إلى المودل (رقم)
  factory CategoryModel.fromFirestore(Map<String, dynamic> json, String docId) {
    return CategoryModel(
      id: int.tryParse(docId) ?? 0, // محاولة تحويل اسم الوثيقة إلى رقم
      titleAr: json['titleAr'] ?? '',
      titleEn: json['titleEn'] ?? '',
      image: json['image'] ?? '',
    );
  }

  // لتحويل الكائن إلى Map عند الحاجة لرفعه إلى الفايربيس
  Map<String, dynamic> toJson() {
    return {
      'titleAr': titleAr,
      'titleEn': titleEn,
      'image': image,
    };
  }
}