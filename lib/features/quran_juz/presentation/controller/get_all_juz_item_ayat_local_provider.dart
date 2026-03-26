import 'package:dartz/dartz.dart';
import 'package:isar/isar.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/core/services/service_locator.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_ayat_local_datasource.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';
import 'package:quran_project/features/quran_juz/data/repository/juz_item_ayat_local_repository_impl.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_local_repository.dart';
import 'package:quran_project/features/quran_juz/domain/usecase/juz_item_ayat_local_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_all_juz_item_ayat_local_provider.g.dart';

@riverpod
class GetAllJuzItemAyatLocalProvider extends _$GetAllJuzItemAyatLocalProvider {
  @override
  Future<List<JuzItemAyatModel>?> build() async {
    return null;
  }

  // create function to update state of riverpod for getting all juz item ayat
  Future<void> getJuzItemAyatList() async {
    // update state into loading state
    state = AsyncValue.loading();

    // add some delay for better transition
    await Future.delayed(Duration(milliseconds: 500));

    try {
      // get list of juz item ayat
      List<JuzItemAyatModel> getListJuzItemAyatModel =
          await _getJuzItemAyatList();

      // update state into data state
      state = AsyncValue.data(getListJuzItemAyatModel);
    } catch (e, s) {
      // update state into error state
      state = AsyncValue.error(e, s);
    }
  }

  // create local function to get all juzt item ayat from usecase
  Future<List<JuzItemAyatModel>> _getJuzItemAyatList() async {
    // create instance of isar
    Isar isar = sl<Isar>();

    // create instance of juz item ayat datasource
    JuzItemAyatLocalDatasource juzItemAyatLocalDatasource =
        JuzItemAyatLocalDatasourceImpl(isar: isar);

    // create instance of juz item ayat repository
    JuzItemAyatLocalRepository juzItemAyatLocalRepository =
        JuzItemAyatLocalRepositoryImpl(
            juzItemAyatLocalDatasource: juzItemAyatLocalDatasource);

    // create instance of juz item ayat local usecase
    JuzItemAyatLocalUsecase juzItemAyatLocalUsecase = JuzItemAyatLocalUsecase(
        juzItemAyatLocalRepository: juzItemAyatLocalRepository);

    // get list juz item ayat local
    Either<Failure, List<JuzItemAyatModel>> response =
        await juzItemAyatLocalUsecase.getItemAyatList();

    return response.fold((e) {
      throw Error();
    }, (data) {
      return data;
    });
  }
}
