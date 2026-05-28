import 'package:hive/hive.dart';
import '../entities/logbook_entry.dart';

part 'logbook_model.g.dart';

@HiveType(typeId: 0)
class LogbookModel extends LogbookEntry {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final DateTime date;
  
  @HiveField(2)
  final String aircraftType;
  
  @HiveField(3)
  final String registration;
  
  @HiveField(4)
  final String routeFrom;
  
  @HiveField(5)
  final String routeTo;
  
  @HiveField(6)
  final double totalTime;
  
  @HiveField(7)
  final String picName;
  
  @HiveField(8)
  final String remarks;

  const LogbookModel({
    required this.id,
    required this.date,
    required this.aircraftType,
    required this.registration,
    required this.routeFrom,
    required this.routeTo,
    required this.totalTime,
    required this.picName,
    this.remarks = '',
  }) : super(
          id: id,
          date: date,
          aircraftType: aircraftType,
          registration: registration,
          routeFrom: routeFrom,
          routeTo: routeTo,
          totalTime: totalTime,
          picName: picName,
          remarks: remarks,
        );

  factory LogbookModel.fromJson(Map<String, dynamic> json) {
    return LogbookModel(
      id: json['id'],
      date: DateTime.parse(json['date']),
      aircraftType: json['aircraftType'],
      registration: json['registration'],
      routeFrom: json['routeFrom'],
      routeTo: json['routeTo'],
      totalTime: json['totalTime'].toDouble(),
      picName: json['picName'],
      remarks: json['remarks'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'aircraftType': aircraftType,
      'registration': registration,
      'routeFrom': routeFrom,
      'routeTo': routeTo,
      'totalTime': totalTime,
      'picName': picName,
      'remarks': remarks,
    };
  }
}
