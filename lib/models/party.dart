class Party {

  final int id;
  final String name;
  final String abbreviation;

  Party({
    required this.id,
    required this.name,
    required this.abbreviation,
  });

  factory Party.fromJson(Map<String, dynamic> json) {
    return Party(
      id: json["ID"] ?? 0,
      name: json["Name"] ?? "",
      abbreviation: json["Abbrev"] ?? "",
    );
  }
}