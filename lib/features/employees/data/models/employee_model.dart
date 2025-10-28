import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class Employee {
  final String name;
  final String position;
  final String imageUrl;

  Employee({
    required this.name,
    required this.position,
    required this.imageUrl,
  });
}
final List<Employee> employees = [
  Employee(
    name: "أحمد حسام",
    position: "مدير قسم تصميم المنتج",
    imageUrl: Assets.images.avatar.path,
  ),
  Employee(
    name: "سارة علي",
    position: "مصممة واجهات المستخدم",
    imageUrl: Assets.images.avatar.path,
  ),
  Employee(
    name: "محمد ناصر",
    position: "مطور تطبيقات Flutter",
    imageUrl:  Assets.images.avatar.path,
  ),
  Employee(
    name: "سارة علي",
    position: "مصممة واجهات المستخدم",
    imageUrl: Assets.images.avatar.path,
  ),
  Employee(
    name: "سارة علي",
    position: "مصممة واجهات المستخدم",
    imageUrl: Assets.images.avatar.path,
  ),
  Employee(
    name: "سارة علي",
    position: "مصممة واجهات المستخدم",
    imageUrl: Assets.images.avatar.path,
  ),
];
