class UserModel {
  final String id;
  final String name;
  final int age;
  final int level;
  final int points;
  final int treesPlanted;
  final int trashCollected;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.age,
    this.level = 1,
    this.points = 0,
    this.treesPlanted = 0,
    this.trashCollected = 0,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'level': level,
      'points': points,
      'treesPlanted': treesPlanted,
      'trashCollected': trashCollected,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  static UserModel fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      level: map['level'] ?? 1,
      points: map['points'] ?? 0,
      treesPlanted: map['treesPlanted'] ?? 0,
      trashCollected: map['trashCollected'] ?? 0,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
    );
  }

  UserModel copyWith({
    String? id,
    String? name,
    int? age,
    int? level,
    int? points,
    int? treesPlanted,
    int? trashCollected,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      level: level ?? this.level,
      points: points ?? this.points,
      treesPlanted: treesPlanted ?? this.treesPlanted,
      trashCollected: trashCollected ?? this.trashCollected,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}