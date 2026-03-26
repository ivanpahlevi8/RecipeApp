import 'package:quran_project/features/Search/domain/entities/quran_edition_entity.dart';

class QuranEditionModel extends QuranEditionEntity {
  QuranEditionModel({
    required super.identifier,
    required super.language,
    required super.name,
    required super.englishName,
    required super.type,
  });

  factory QuranEditionModel.fromJson(Map<String, dynamic> jsonData) {
    return QuranEditionModel(
      identifier: jsonData['identifier'],
      language: jsonData['language'],
      name: jsonData['name'],
      englishName: jsonData['englishName'],
      type: jsonData['type'],
    );
  }
}
