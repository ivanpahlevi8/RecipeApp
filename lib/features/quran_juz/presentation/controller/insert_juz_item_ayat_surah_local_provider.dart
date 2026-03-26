import 'package:dartz/dartz.dart';
import 'package:isar/isar.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/core/services/service_locator.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_ayat_surah_local_datasource.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_surah_model.dart';
import 'package:quran_project/features/quran_juz/data/repository/juz_item_ayat_surah_local_repository_impl.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_surah_local_repository.dart';
import 'package:quran_project/features/quran_juz/domain/usecase/juz_item_ayat_surah_local_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'insert_juz_item_ayat_surah_local_provider.g.dart';

@riverpod
class InsertJuzItemAyatSurahLocalProvider
    extends _$InsertJuzItemAyatSurahLocalProvider {
  @override
  Future<String?> build() async {
    return null;
  }

  // create function to insert juz item ayat surah
  Future<void> insertJuzItemAyatSurah(JuzItemAyatSurahModel item) async {
    // update state into loading state
    state = AsyncValue.loading();

    // add some delay for better transition
    await Future.delayed(Duration(seconds: 1));

    try {
      // get data
      String getData = await _insertJuztItem(item);

      // update state
      state = AsyncValue.data(getData);
    } catch (e, s) {
      // update state into error state
      state = AsyncValue.error(e, s);
    }
  }

  Future<String> _insertJuztItem(JuzItemAyatSurahModel item) async {
    // get isar dependency
    final isar = sl<Isar>();

    // create instance of juz item ayat surah local data source
    JuzItemAyatSurahLocalDatasource juzItemAyatSurahLocalDatasource =
        JuzItemAyatSurahLocalDatasourceImpl(isar: isar);

    // create instance of juz item aya surah local repository
    JuzItemAyatSurahLocalRepository juzItemAyatSurahLocalRepository =
        JuzItemAyatSurahLocalRepositoryImpl(
            juzItemAyatSurahLocalDatasource: juzItemAyatSurahLocalDatasource);

    // create instance of juz item ayat surah local usecase
    JuzItemAyatSurahLocalUsecase juzItemAyatSurahLocalUsecase =
        JuzItemAyatSurahLocalUsecase(
            juzItemAyatSurahLocalRepository: juzItemAyatSurahLocalRepository);

    // insert ayat surah to db
    Either<Failure, String> response =
        await juzItemAyatSurahLocalUsecase.insertItemAyatSurah(item);

    // return data
    return response.fold((e) {
      throw Exception();
    }, (data) {
      return data;
    });
  }
}
