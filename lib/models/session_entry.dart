import 'package:hive/hive.dart';

part 'session_entry.g.dart';

@HiveType(typeId: 0)
class SessionEntry extends HiveObject {
  @HiveField(0)
  DateTime date;

  @HiveField(1)
  String softStartTime;

  @HiveField(2)
  String startTime;

  @HiveField(3)
  String endTime;

  @HiveField(4)
  String triggerType;

  @HiveField(5)
  String mentalState;

  @HiveField(6)
  String mood;

  @HiveField(7)
  String duration;

  @HiveField(8)
  String satisfaction;

  @HiveField(9)
  bool climaxed;

  @HiveField(10)
  String motivationAfter;

  @HiveField(11)
  String regret;

  @HiveField(12)
  String toolsUsed;

  @HiveField(13)
  String stimulantsUsed;

  @HiveField(14)
  String location;

  @HiveField(15)
  String hydrationLevel;

  @HiveField(16)
  String drugs;

  @HiveField(17)
  String ssri;

  @HiveField(18)
  String notes;

  SessionEntry({
    required this.date,
    required this.softStartTime,
    required this.startTime,
    required this.endTime,
    required this.triggerType,
    required this.mentalState,
    required this.mood,
    required this.duration,
    required this.satisfaction,
    required this.climaxed,
    required this.motivationAfter,
    required this.regret,
    required this.toolsUsed,
    required this.stimulantsUsed,
    required this.location,
    required this.hydrationLevel,
    required this.drugs,
    required this.ssri,
    required this.notes,
  });
}
