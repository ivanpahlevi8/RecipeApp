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

part 'insert_juz_item_ayat_local_provider.g.dart';

@riverpod
class InsertJuzItemAyatLocalProvider extends _$InsertJuzItemAyatLocalProvider {
  @override
  Future<String?> build() async {
    return null;
  }

  // function ton insert juz item
  Future<void> insertItemAyat(JuzItemAyatModel itemAyat) async {
    // update state into loading state
    state = AsyncValue.loading();

    try {
      // insert item ayat
      String response = await _insertItemAyat(itemAyat);

      // add some delay for better transition
      await Future.delayed(Duration(milliseconds: 500));

      // update state into data state
      state = AsyncValue.data(response);
    } catch (e, s) {
      // update state into error state
      state = AsyncValue.error(e, s);
    }
  }

  // create local function to insert juz item ayat to db
  Future<String> _insertItemAyat(JuzItemAyatModel itemAyat) async {
    // get isar from dependency injection
    Isar isar = sl<Isar>();

    // create datasource juz item ayat local
    JuzItemAyatLocalDatasource juzItemAyatLocalDatasource =
        JuzItemAyatLocalDatasourceImpl(isar: isar);

    // create repository juz item ayat local instance
    JuzItemAyatLocalRepository juzItemAyatLocalRepository =
        JuzItemAyatLocalRepositoryImpl(
            juzItemAyatLocalDatasource: juzItemAyatLocalDatasource);

    // create use case juz item ayat local instance
    JuzItemAyatLocalUsecase juzItemAyatLocalUsecase = JuzItemAyatLocalUsecase(
        juzItemAyatLocalRepository: juzItemAyatLocalRepository);

    Either<Failure, String> response =
        await juzItemAyatLocalUsecase.insertItemAyat(itemAyat);

    return response.fold((e) {
      throw Exception();
    }, (data) {
      return data;
    });
  }
}
