import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/Sajadah/data/datasource/surah_sajda_remote_datasource.dart';
import 'package:quran_project/features/Sajadah/data/repository/surah_sajda_repository_impl.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_list_entity.dart';
import 'package:quran_project/features/Sajadah/domain/usecase/surah_sajda_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ayats_sajda_provider.g.dart';

@riverpod
class AyatsSajda extends _$AyatsSajda {
  @override
  Future<AyatSajdaListEntity> build() async {
    return AyatSajdaListEntity(sajdaAyats: []);
  }

  // create function to get data
  Future<void> getAyatsSajda() async {
    state = AsyncValue.loading();

    try {
      // get data
      final getData = await _getData();

      // update state
      state = AsyncValue.data(getData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<AyatSajdaListEntity> _getData() async {
    // create instance of datasource
    SurahSajdaRemoteDatasourceImpl surahSajdaRemoteDatasource =
        SurahSajdaRemoteDatasourceImpl(dio: Dio());

    // create instance of repository
    SurahSajdaRepositoryImpl surahSajdaRepository = SurahSajdaRepositoryImpl(
        surahSajdaRemoteDatasource: surahSajdaRemoteDatasource);

    // create instance of usecase
    SurahSajdaUsecase surahSajdaUseCase =
        SurahSajdaUsecase(surahSajdaRepository: surahSajdaRepository);

    // get data
    final getData = await surahSajdaUseCase.getAyatsSajda();

    // return data
    return getData.fold((error) {
      throw ServerException();
    }, (data) {
      return data;
    });
  }
}
