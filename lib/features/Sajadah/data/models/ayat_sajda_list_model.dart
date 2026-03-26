import 'package:quran_project/features/Sajadah/data/models/ayat_sajda_model.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_list_entity.dart';

class AyatSajdaListModel extends AyatSajdaListEntity {
  AyatSajdaListModel({
    required super.sajdaAyats,
  });

  factory AyatSajdaListModel.fromJson(Map<String, dynamic> jsonData) {
    // create sajda list
    List<AyatSajdaModel> sajdaAyats =
        ((jsonData['ayahs'] ?? []) as List<dynamic>).map((data) {
      return AyatSajdaModel.fromJson(data);
    }).toList();

    return AyatSajdaListModel(sajdaAyats: sajdaAyats);
  }
}
