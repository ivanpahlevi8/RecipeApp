import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Home/data/datasource/surah_detail_remote_datasource.dart';
import 'package:quran_project/features/Home/data/repository/surah_detail_repository_impl.dart';
import 'package:quran_project/features/Home/domain/entities/surah_detail_entity.dart';
import 'package:quran_project/features/Home/domain/usecase/surah_detail_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'surah_detail_controller.g.dart';

@riverpod
class SurahDetail extends _$SurahDetail {
  @override
  Future<SurahDetailEntity?> build() async {
    return null;
  }

  Future<void> searchSurahDetail({required int surahNumber}) async {
    state = AsyncValue.loading();

    try {
      // get data
      SurahDetailEntity surahData = await search(surahNumber: surahNumber);

      // update state
      state = AsyncValue.data(surahData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<SurahDetailEntity> search({required int surahNumber}) async {
    // create instance of surah detail datasource
    SurahDetailRemoteDatasourceImpl surahDetailRemoteDatasourceImpl =
        SurahDetailRemoteDatasourceImpl(dio: Dio());

    // create instance of surah detail repository
    SurahDetailRepositoryImpl surahDetailRepositoryImpl =
        SurahDetailRepositoryImpl(
            surahDetailRemoteDatasource: surahDetailRemoteDatasourceImpl);

    // create instance of surah detail usecase
    SurahDetailUsecase surahDetailUsecase =
        SurahDetailUsecase(surahDetailRepository: surahDetailRepositoryImpl);

    // get surah detail
    Either<Failure, SurahDetailEntity> response =
        await surahDetailUsecase.getSurahDetail(surahNumber: surahNumber);

    return response.fold((error) {
      throw ServerFailure(
          errorMessage: "Error when getting surah detail : $error");
    }, (data) {
      return data;
    });
  }
}
