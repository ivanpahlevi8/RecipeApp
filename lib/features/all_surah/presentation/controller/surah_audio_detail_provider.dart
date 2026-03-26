import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/data/datasource/surah_ayat_audio_remote_datasource.dart';
import 'package:quran_project/features/all_surah/data/repository/surah_audio_detail_repository_impl.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_audio_meta_entity.dart';
import 'package:quran_project/features/all_surah/domain/usecase/surah_audio_detail_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'surah_audio_detail_provider.g.dart';

@riverpod
class SurahAudioDetail extends _$SurahAudioDetail {
  @override
  Future<SurahAudioMetaEntity?> build() async {
    return null;
  }

  Future<void> getSurahDetail({required int surahNumber}) async {
    // set state to loading state
    state = AsyncValue.loading();

    try {
      // get value
      SurahAudioMetaEntity surahAudioDetail =
          await getSurahAudioDetail(surahNumber: surahNumber);

      // set state to data state
      state = AsyncValue.data(surahAudioDetail);
    } catch (error, stackTrace) {
      // set state to error
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create function to get surah audio detail entity
  Future<SurahAudioMetaEntity> getSurahAudioDetail(
      {required int surahNumber}) async {
    // create instance of surah audio detial datasource
    SurahAyatAudioRemoteDatasourceImpl surahAyatAudioRemoteDatasource =
        SurahAyatAudioRemoteDatasourceImpl(dio: Dio());

    // create instance of surah audio detail repository
    SurahAudioDetailRepositoryImpl surahAudioDetailRepository =
        SurahAudioDetailRepositoryImpl(
            surahAyatAudioRemoteDatasource: surahAyatAudioRemoteDatasource);

    // create instance of surah audio detial use case
    SurahAudioDetailUsecase surahAudioDetailUsecase = SurahAudioDetailUsecase(
        surahAudioDetailRepository: surahAudioDetailRepository);

    // get data from remote repo
    Either<Failure, SurahAudioMetaEntity> getData =
        await surahAudioDetailUsecase.getSurahAudio(
            surahNumber: surahNumber.toString());

    // return data
    return getData.fold((error) {
      throw ServerFailure(
          errorMessage:
              "Error when getting surah detail : ${error.errorMessage}");
    }, (data) {
      return data;
    });
  }
}
