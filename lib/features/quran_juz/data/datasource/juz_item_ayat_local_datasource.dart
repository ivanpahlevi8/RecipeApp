import 'package:isar/isar.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/quran_juz/data/collections/juz_item_ayat_collection.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_surah_entity.dart';

abstract class JuzItemAyatLocalDatasource {
  // create function to insert item ayat
  Future<String> insertAyatItem(JuzItemAyatModel ayatItem);

  // create function to delete item ayat
  Future<String> deleteAyatItem(String ayatText);

  // create function to retrieve all item ayat
  Future<List<JuzItemAyatModel>> getListAyatItem();
}

class JuzItemAyatLocalDatasourceImpl implements JuzItemAyatLocalDatasource {
  final Isar isar;

  const JuzItemAyatLocalDatasourceImpl({
    required this.isar,
  });

  @override
  Future<String> deleteAyatItem(String ayatText) async {
    try {
      // get ayat item by ayat text
      isar.writeTxn(() async {
        // get surah by ayat text
        JuzItemAyatCollection? ayatItem = await isar.juzItemAyatCollections
            .where()
            .ayatTextEqualTo(ayatText)
            .findFirst();

        // check if ayat item exist or note
        if (ayatItem == null) {
          // throw exception if ayat item null
          throw Exception();
        }

        // if ayat item exist, delete ayat item
        await isar.juzItemAyatCollections.delete(ayatItem.id);

        // return success message
        return "Success Deleting Item Ayat With Ayat Text : $ayatText";
      });

      return "Success Deleting Ayat Item With ayat text : $ayatText";
    } on Exception {
      throw ServerException();
    }
  }

  @override
  Future<List<JuzItemAyatModel>> getListAyatItem() async {
    try {
      // get all ayat item collection
      List<JuzItemAyatCollection> getItemAyatList =
          await isar.juzItemAyatCollections.where().findAll();

      // map ayat iten collection inot item ayat model
      List<JuzItemAyatModel> itemAyatModelList = getItemAyatList.map((item) {
        return JuzItemAyatModel(
          ayatNumber: item.ayatNumber ?? 0,
          ayatText: item.ayatText ?? "",
          ayatSurah: JuzItemAyatSurahEntity(
            surahNumber: item.surahNumber ?? 0,
            surahText: item.surahAyatText ?? "",
            surahEnglishName: item.surahAyatEnglishName ?? "",
            surahEnglishTranslation: item.surahAyatEnglishTranslation ?? "",
            surahRevelationType: item.surahAyatRevelationType ?? "",
            surahAyatNumber: item.surahAyatNumber ?? 0,
          ),
          ayatNumberInSurah: item.ayatNumberInSurah ?? 0,
          ayatJuzNumber: item.ayatJuzNumber ?? 0,
          ayatManzilNumber: item.ayatManzilNumber ?? 0,
          ayatPageNumber: item.ayatPageNumber ?? 0,
          ayatRukuNumber: item.ayatRukuNumber ?? 0,
          ayatHizbQuarter: item.ayatHizbQuarter ?? 0,
          ayatSajda: item.ayatSajda ?? false,
        );
      }).toList();

      // return item ayat model list
      return itemAyatModelList;
    } on Exception {
      throw Exception();
    }
  }

  @override
  Future<String> insertAyatItem(JuzItemAyatModel ayatItem) async {
    try {
      isar.writeTxn(() async {
        // create ayat item collection from model
        JuzItemAyatCollection ayatItemCollection = JuzItemAyatCollection();
        ayatItemCollection.ayatNumber = ayatItem.ayatNumber;
        ayatItemCollection.ayatText = ayatItem.ayatText;
        ayatItemCollection.surahNumber = ayatItem.ayatSurah.surahNumber;
        ayatItemCollection.surahAyatText = ayatItem.ayatSurah.surahEnglishName;
        ayatItemCollection.surahAyatEnglishName =
            ayatItem.ayatSurah.surahEnglishName;
        ayatItemCollection.surahAyatEnglishTranslation =
            ayatItem.ayatSurah.surahEnglishTranslation;
        ayatItemCollection.surahAyatRevelationType =
            ayatItem.ayatSurah.surahRevelationType;
        ayatItemCollection.surahAyatNumber = ayatItem.ayatSurah.surahAyatNumber;
        ayatItemCollection.ayatNumberInSurah = ayatItem.ayatNumberInSurah;
        ayatItemCollection.ayatJuzNumber = ayatItem.ayatJuzNumber;
        ayatItemCollection.ayatManzilNumber = ayatItem.ayatManzilNumber;
        ayatItemCollection.ayatPageNumber = ayatItem.ayatPageNumber;
        ayatItemCollection.ayatRukuNumber = ayatItem.ayatRukuNumber;
        ayatItemCollection.ayatHizbQuarter = ayatItem.ayatHizbQuarter;
        ayatItemCollection.ayatSajda = ayatItem.ayatSajda;

        // call function to insert ayat item
        await isar.juzItemAyatCollections.put(ayatItemCollection);
      });

      // return success message
      return "Success Insert Ayat Item With Ayat Text : ${ayatItem.ayatText}";
    } on Exception {
      throw Exception();
    }
  }
}
