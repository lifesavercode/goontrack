import 'package:hive/hive.dart';

part 'session_entry.g.dart';

@HiveType(typeId: 0)
class SessionEntry extends HiveObject {
  @HiveField(0)
  DateTime date;

  @HiveField(1)
  String startTime;

  @HiveField(2)
  String endTime;

  @HiveField(3)
  String triggerType;

  @HiveField(4)
  String mentalState;

  @HiveField(5)
  String mood;

  @HiveField(6)
  String duration;

  @HiveField(7)
  String satisfaction;

  @HiveField(8)
  bool climaxed;

  @HiveField(9)
  String motivationAfter;

  @HiveField(10)
  String regret;

  @HiveField(11)
  String toolsUsed;

  @HiveField(12)
  String location;

  @HiveField(13)
  String hydrationLevel;

  @HiveField(14)
  String drugs;

  @HiveField(15)
  String ssriUsage;

  @HiveField(16)
  String notes;

  SessionEntry({
    required this.date,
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
    required this.location,
    required this.hydrationLevel,
    required this.drugs,
    required this.ssriUsage,
    required this.notes,
  });
}
