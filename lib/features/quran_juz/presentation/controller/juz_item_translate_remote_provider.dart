import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_translate_remote_datasource.dart';
import 'package:quran_project/features/quran_juz/data/repository/juz_iitem_translate_remote_repository_impl.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_translate_remote_repository.dart';
import 'package:quran_project/features/quran_juz/domain/usecase/juz_item_translate_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'juz_item_translate_remote_provider.g.dart';

@riverpod
class JuzItemTranslateRemote extends _$JuzItemTranslateRemote {
  @override
  Future<JuzItemDataEntity?> build() async {
    return null;
  }

  // create function to init data
  Future<void> initData(int juzNum) async {
    // set state to loading state
    state = AsyncValue.loading();

    try {
      // get data
      JuzItemDataEntity getData = await _getJuzItemTranslate(juzNum);

      // update state into data state
      state = AsyncValue.data(
        getData,
      );
    } catch (error, stackTrace) {
      // update state into error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create function to get juz item translate
  Future<JuzItemDataEntity> _getJuzItemTranslate(int juzNum) async {
    // create instance of juz item translate remote data source
    JuzItemTranslateRemoteDatasource juzItemTranslateRemoteDatasource =
        JuzItemTranslateRemoteDatasourceImpl(
      dio: Dio(),
    );

    // create instance of juz item translate remote repository
    JuzItemTranslateRemoteRepository juzItemTranslateRemoteRepository =
        JuzIitemTranslateRemoteRepositoryImpl(
      juzItemTranslateRemoteDatasource: juzItemTranslateRemoteDatasource,
    );

    // create instance of juz item translate usecase
    JuzItemTranslateUsecase juzItemTranslateUsecase = JuzItemTranslateUsecase(
      juzItemTranslateRemoteRepository: juzItemTranslateRemoteRepository,
    );

    // performed search
    Either<Failure, JuzItemDataEntity> getResponse =
        await juzItemTranslateUsecase.getJuzTranslate(juzNum);

    // return search
    return getResponse.fold(
      (err) {
        // throw exception
        throw ServerFailure(errorMessage: "Error Happen : ${err.errorMessage}");
      },
      (data) {
        // return data
        return data;
      },
    );
  }
}
