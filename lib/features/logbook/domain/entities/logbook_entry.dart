import 'package:equatable/equatable.dart';

class LogbookEntry extends Equatable {
  final String id;
  final DateTime date;
  final String aircraftType;
  final String registration;
  final String routeFrom;
  final String routeTo;
  final double totalTime;
  final String picName;
  final String remarks;

  const LogbookEntry({
    required this.id,
    required this.date,
    required this.aircraftType,
    required this.registration,
    required this.routeFrom,
    required this.routeTo,
    required this.totalTime,
    required this.picName,
    this.remarks = '',
  });

  @override
  List<Object?> get props => [id, date, aircraftType, registration, totalTime];
}
