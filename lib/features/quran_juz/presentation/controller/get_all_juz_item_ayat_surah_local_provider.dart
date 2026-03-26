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

part 'get_all_juz_item_ayat_surah_local_provider.g.dart';

@riverpod
class GetAllJuzItemAyatSurahLocalProvider
    extends _$GetAllJuzItemAyatSurahLocalProvider {
  @override
  Future<List<JuzItemAyatSurahModel>> build() async {
    return [];
  }

  Future<void> getListItemAyatSurah() async {
    // update state into loading state
    state = AsyncValue.loading();

    // add some delay for better transition
    await Future.delayed(Duration(seconds: 1));

    try {
      // get item ayat surah list
      List<JuzItemAyatSurahModel> getDataList = await _getItemAyatSurahList();

      // update state into data state
      state = AsyncValue.data(getDataList);
    } catch (e, s) {
      // update state into error state
      state = AsyncValue.error(e, s);
    }
  }

  // create local function to get list of item ayat surah
  Future<List<JuzItemAyatSurahModel>> _getItemAyatSurahList() async {
    // get isar from dependency injection
    final Isar isar = sl<Isar>();

    // create juz item ayat surah local datasource
    final JuzItemAyatSurahLocalDatasource juzItemAyatSurahLocalDatasource =
        JuzItemAyatSurahLocalDatasourceImpl(isar: isar);

    // create juz item ayat surah local repository
    final JuzItemAyatSurahLocalRepository juzItemAyatSurahLocalRepository =
        JuzItemAyatSurahLocalRepositoryImpl(
            juzItemAyatSurahLocalDatasource: juzItemAyatSurahLocalDatasource);

    // create juz item ayat surah local usecase
    final JuzItemAyatSurahLocalUsecase juzItemAyatSurahLocalUsecase =
        JuzItemAyatSurahLocalUsecase(
            juzItemAyatSurahLocalRepository: juzItemAyatSurahLocalRepository);

    // get list of item ayat surah
    Either<Failure, List<JuzItemAyatSurahModel>> response =
        await juzItemAyatSurahLocalUsecase.getItemAyatSurahList();

    // return response
    return response.fold((e) {
      throw Exception();
    }, (data) {
      return data;
    });
  }
}
