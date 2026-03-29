class Election {
  final int id;
  final String name;
  final DateTime startTime;
  final DateTime endTime;

  Election({
    required this.id,
    required this.name,
    required this.startTime,
    required this.endTime,
  });

  factory Election.fromJson(Map<String, dynamic> json) {
    return Election(
      id: json["ID"],
      name: json["Name"],
      startTime: DateTime.parse(json["StartTime"]),
      endTime: DateTime.parse(json["EndTime"]),
    );
  }
}