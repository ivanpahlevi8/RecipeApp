import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/data/datasource/all_surah_remote_datasource.dart';
import 'package:quran_project/features/all_surah/data/repository/all_surah_repository_impl.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_data_list_entity.dart';
import 'package:quran_project/features/all_surah/domain/usecase/all_surah_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'all_surah_provider.g.dart';

@riverpod
class AllSurah extends _$AllSurah {
  @override
  Future<SurahDataListEntity> build() {
    return getData();
  }

  Future<SurahDataListEntity> getData() async {
    // create instance of all surah remote data source
    AllSurahRemoteDatsourceImpl allSurahRemoteDatsourceImpl =
        AllSurahRemoteDatsourceImpl(dio: Dio());

    // create instance of all surah repository impl
    AllSurahRepositoryImpl allSurahRepositoryImpl = AllSurahRepositoryImpl(
        allSurahRemoteDatasource: allSurahRemoteDatsourceImpl);

    // create instance of all surah use case
    AllSurahUsecase allSurahUsecase =
        AllSurahUsecase(allSurahRepository: allSurahRepositoryImpl);

    // get data
    Either<Failure, SurahDataListEntity> getData =
        await allSurahUsecase.getAllSurah();

    // return data
    return getData.fold((error) {
      return SurahDataListEntity(allSurahList: []);
    }, (data) {
      return data;
    });
  }
}
