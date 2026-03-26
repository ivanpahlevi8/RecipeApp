import 'package:dartz/dartz.dart';
import 'package:isar/isar.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/core/services/service_locator.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_ayat_local_datasource.dart';
import 'package:quran_project/features/quran_juz/data/repository/juz_item_ayat_local_repository_impl.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_local_repository.dart';
import 'package:quran_project/features/quran_juz/domain/usecase/juz_item_ayat_local_usecase.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/get_all_juz_item_ayat_local_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_juz_item_ayat_local_provider.g.dart';

@riverpod
class DeleteJuzItemAyatLocalProvider extends _$DeleteJuzItemAyatLocalProvider {
  @override
  Future<String?> build() async {
    return null;
  }

  // create function to update state when deleting juz item
  Future<void> deleteJuzItemAyat(String ayatText) async {
    // update state into loading state
    state = AsyncValue.loading();

    // add some delay for better trasition
    await Future.delayed(Duration(milliseconds: 1000));

    // init again list of just item ayat
    ref
        .read(getAllJuzItemAyatLocalProviderProvider.notifier)
        .getJuzItemAyatList();

    try {
      // delete juz item ayat
      String response = await _deleteJuzItemAyat(ayatText);

      // update state into data state
      state = AsyncValue.data(response);
    } catch (error, stackTrace) {
      // update state into error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create local function to delete juz item ayat
  Future<String> _deleteJuzItemAyat(String ayatText) async {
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

    // delete juz item
    Either<Failure, String> response =
        await juzItemAyatLocalUsecase.deleteItemAyat(ayatText);

    // check for response
    return response.fold((e) {
      throw e;
    }, (data) {
      return data;
    });
  }
}
