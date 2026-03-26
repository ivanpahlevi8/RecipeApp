import 'package:quran_project/features/quran_juz/domain/entity/juz_item_edition_entity.dart';

class JuzItemEditionModel extends JuzItemEditionEntity {
  JuzItemEditionModel({
    required super.editionIdentifier,
    required super.editionLanguage,
    required super.editionName,
    required super.editionEnglishName,
    required super.editionFormat,
    required super.editionType,
    required super.editionDirection,
  });

  factory JuzItemEditionModel.fromJson(Map<String, dynamic> jsonData) {
    return JuzItemEditionModel(
      editionIdentifier: jsonData['identifier'] ?? "",
      editionLanguage: jsonData['language'] ?? "",
      editionName: jsonData['name'] ?? "",
      editionEnglishName: jsonData['englishName'] ?? "",
      editionFormat: jsonData['format'] ?? "",
      editionType: jsonData['type'] ?? "",
      editionDirection: jsonData['direction'] ?? "",
    );
  }
}
