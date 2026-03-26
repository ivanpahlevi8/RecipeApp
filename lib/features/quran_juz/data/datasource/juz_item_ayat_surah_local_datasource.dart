import 'package:isar/isar.dart';
import 'package:quran_project/features/quran_juz/data/collections/juz_item_ayat_surah_collection.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_surah_model.dart';

abstract class JuzItemAyatSurahLocalDatasource {
  // crete function to get ayat surah local collection
  Future<List<JuzItemAyatSurahModel>> getAyatSurahLocal();

  // create function to insert ayat surah local collection
  Future<String> insertAyatSurahLocal(JuzItemAyatSurahModel item);

  // create function to delete ayat surah local collection
  Future<String> deleteAyatSurahLocal(String surahText);
}

class JuzItemAyatSurahLocalDatasourceImpl
    implements JuzItemAyatSurahLocalDatasource {
  // create instance of isar
  final Isar isar;

  // create constructor of isar to be injected
  const JuzItemAyatSurahLocalDatasourceImpl({required this.isar});

  @override
  Future<String> deleteAyatSurahLocal(String surahText) async {
    try {
      await isar.writeTxn(() async {
        // get surah based on its surah text name
        JuzItemAyatSurahCollection? getSurah = await isar
            .juzItemAyatSurahCollections
            .where()
            .surahTextEqualTo(surahText)
            .findFirst();

        // check is surah exist or not
        if (getSurah == null) {
          throw Exception();
        }

        // delete data
        await isar.juzItemAyatSurahCollections.delete(getSurah.id);
      });

      return "Success deleting ayat surah local with name $surahText";
    } on Exception {
      throw Exception();
    }
  }

  @override
  Future<List<JuzItemAyatSurahModel>> getAyatSurahLocal() async {
    try {
      // get all ayat surah local data
      final getAyatSurahLocalList =
          await isar.juzItemAyatSurahCollections.where().findAll();

      // create juz item ayat surah list
      List<JuzItemAyatSurahModel> dataReturned =
          getAyatSurahLocalList.map((data) {
        return JuzItemAyatSurahModel(
          surahNumber: data.surahNumber ?? 0,
          surahText: data.surahText ?? "",
          surahEnglishName: data.surahEnglishName ?? "",
          surahEnglishTranslation: data.surahEnglishTranslation ?? "",
          surahRevelationType: data.surahRevelationType ?? "",
          surahAyatNumber: data.surahAyatNumber ?? 0,
        );
      }).toList();

      // return data
      return dataReturned;
    } on Exception {
      throw Exception();
    }
  }

  @override
  Future<String> insertAyatSurahLocal(JuzItemAyatSurahModel item) async {
    try {
      // create collection object
      JuzItemAyatSurahCollection surahCollection = JuzItemAyatSurahCollection();

      // populated surah ayat surah colection
      surahCollection.surahNumber = item.surahNumber;
      surahCollection.surahText = item.surahText;
      surahCollection.surahEnglishName = item.surahEnglishName;
      surahCollection.surahEnglishTranslation = item.surahEnglishTranslation;
      surahCollection.surahRevelationType = item.surahRevelationType;
      surahCollection.surahAyatNumber = item.surahAyatNumber;

      await isar.writeTxn(() async {
        // insert into db
        await isar.juzItemAyatSurahCollections.put(surahCollection);
      });

      return "Success inserting ayat surah with surah name : ${item.surahEnglishName}";
    } on Exception {
      throw Exception();
    }
  }
}
