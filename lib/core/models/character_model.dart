import 'package:hive/hive.dart';

part 'character_model.g.dart'; // generated adapter file

@HiveType(typeId: 0)
class CharacterModel {
  CharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
  });

  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String status;

  @HiveField(3)
  final String species;

  @HiveField(4)
  final String gender;

  @HiveField(5)
  final Location? origin;

  @HiveField(6)
  final Location? location;

  @HiveField(7)
  final String image;

  CharacterModel copyWith({
    int? id,
    String? name,
    String? status,
    String? species,
    String? gender,
    Location? origin,
    Location? location,
    String? image,
  }) {
    return CharacterModel(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      species: species ?? this.species,
      gender: gender ?? this.gender,
      origin: origin ?? this.origin,
      location: location ?? this.location,
      image: image ?? this.image,
    );
  }

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json["id"],
      name: json["name"],
      status: json["status"],
      species: json["species"],
      gender: json["gender"],
      origin: json["origin"] == null ? null : Location.fromJson(json["origin"]),
      location: json["location"] == null ? null : Location.fromJson(json["location"]),
      image: json["image"],
    );
  }
}

@HiveType(typeId: 1)
class Location extends HiveObject {
  Location({required this.name, required this.url});

  @HiveField(0)
  final String? name;

  @HiveField(1)
  final String? url;

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(name: json["name"], url: json["url"]);
  }
}
