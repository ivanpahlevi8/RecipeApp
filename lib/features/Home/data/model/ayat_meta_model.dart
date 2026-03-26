import 'package:quran_project/features/Home/domain/entities/ayat_meta_entity.dart';

class AyatMetaModel extends AyatMetaEntity {
  AyatMetaModel({
    required super.numAyat,
  });

  factory AyatMetaModel.fromJson(Map<String, dynamic> data) {
    return AyatMetaModel(
      numAyat: data['count'],
    );
  }
}
