import 'package:dartz/dartz.dart';
import 'package:isar/isar.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/core/services/service_locator.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_ayat_surah_local_datasource.dart';
import 'package:quran_project/features/quran_juz/data/repository/juz_item_ayat_surah_local_repository_impl.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_surah_local_repository.dart';
import 'package:quran_project/features/quran_juz/domain/usecase/juz_item_ayat_surah_local_usecase.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/get_all_juz_item_ayat_surah_local_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_juz_item_ayat_surah_local_provider.g.dart';

@riverpod
class DeleteJuzItemAyatSurahLocalProvider
    extends _$DeleteJuzItemAyatSurahLocalProvider {
  @override
  Future<String?> build() async {
    return null;
  }

  // create function to delete juz item ayat surah local provider
  Future<void> deleteJuzItemAyatSurah(String surahText) async {
    // update state into loading state
    state = AsyncValue.loading();

    // add some delay for better transition
    await Future.delayed(Duration(seconds: 1));

    try {
      // get data
      String response = await _deleteJuzItemAyatSurah(surahText);

      // update state into data state
      state = AsyncValue.data(response);

      // reinvoke list of juz
      ref
          .read(getAllJuzItemAyatSurahLocalProviderProvider.notifier)
          .getListItemAyatSurah();
    } catch (e, s) {
      // update state into error state
      state = AsyncValue.error(e, s);
    }
  }

  // local function to delete juz item ayat surah local provider
  Future<String> _deleteJuzItemAyatSurah(String surahText) async {
    // get iser from di
    final Isar isar = sl<Isar>();

    // create instance of juz item ayat surah local datasource
    final JuzItemAyatSurahLocalDatasource juzItemAyatSurahLocalDatasource =
        JuzItemAyatSurahLocalDatasourceImpl(isar: isar);

    // create instance of juz item ayat surah local repository
    final JuzItemAyatSurahLocalRepository juzItemAyatSurahLocalRepository =
        JuzItemAyatSurahLocalRepositoryImpl(
            juzItemAyatSurahLocalDatasource: juzItemAyatSurahLocalDatasource);

    // create instance of juz item ayat surah local usecase
    final JuzItemAyatSurahLocalUsecase juzItemAyatSurahLocalUsecase =
        JuzItemAyatSurahLocalUsecase(
            juzItemAyatSurahLocalRepository: juzItemAyatSurahLocalRepository);

    // delete juz item ayat syrah
    Either<Failure, String> response =
        await juzItemAyatSurahLocalUsecase.deleteItemAyatSurah(surahText);

    // return response
    return response.fold((e) {
      throw Exception();
    }, (data) {
      return data;
    });
  }
}
