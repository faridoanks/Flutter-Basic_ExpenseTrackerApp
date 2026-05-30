import 'package:alarm/alarm.dart';

class AlarmModel {
  String? id;
  String? category;
  String? description;
  DateTime? date;
  bool? isActive;
  String? audioPath;

  AlarmModel({
    required this.id,
    required this.category,
    this.description,
    required this.date,
    required this.isActive,
    required this.audioPath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'description': description,
      'date': date!.toIso8601String(),
      'isActive': isActive! ? 1 : 0,
      'audioPath' : audioPath
    };
  }

  factory AlarmModel.fromMap(Map<String, dynamic> map) {
    return AlarmModel(
      id: map['id'].toString(),
      category: map['category'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      isActive: map['isActive'] == 1,
      audioPath: map['audioPath']
    );
  }
}
