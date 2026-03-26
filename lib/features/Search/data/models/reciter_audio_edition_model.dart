import 'package:quran_project/features/Search/domain/entities/reciter_audio_edition_entity.dart';

class ReciterAudioEditionModel extends ReciterAudioEditionEntity {
  ReciterAudioEditionModel({
    required super.identifier,
    required super.language,
    required super.arabText,
    required super.englishName,
    required super.format,
    required super.type,
    required super.direction,
  });

  factory ReciterAudioEditionModel.fromJson(Map<String, dynamic> jsonData) {
    return ReciterAudioEditionModel(
      identifier: jsonData['identifier'] ?? "",
      language: jsonData['language'] ?? "",
      arabText: jsonData['name'] ?? "",
      englishName: jsonData['englishName'] ?? "",
      format: jsonData['format'] ?? "",
      type: jsonData['type'] ?? "",
      direction: jsonData['direction'] ?? "",
    );
  }
}
