import 'package:quran_project/features/Sajadah/domain/entities/sajda_entity.dart';

class SajdaModel extends SajdaEntity {
  SajdaModel({
    required super.id,
    required super.recomended,
    required super.obligatory,
  });

  factory SajdaModel.fromJson(Map<String, dynamic> jsonData) {
    return SajdaModel(
      id: jsonData['id'] ?? 0,
      recomended: jsonData['recomended'] ?? false,
      obligatory: jsonData['obligatory'] ?? false,
    );
  }
}
