import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Home/data/datasource/meta_data_remote_datasource.dart';
import 'package:quran_project/features/Home/data/repository/meta_data_repository_impl.dart';
import 'package:quran_project/features/Home/domain/entities/ayat_meta_entity.dart';
import 'package:quran_project/features/Home/domain/entities/meta_data_entity.dart';
import 'package:quran_project/features/Home/domain/entities/surah_list_entity.dart';
import 'package:quran_project/features/Home/domain/usecase/meta_data_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meta_data_controller.g.dart';

@riverpod
class MetaData extends _$MetaData {
  @override
  Future<MetaDataEntity> build() {
    return search();
  }

  Future<MetaDataEntity> search() async {
    // create instance of meta data datasource
    MetaDataRemoteDatasourceImpl metaDataRemoteDatasourceImpl =
        MetaDataRemoteDatasourceImpl(dio: Dio());

    // create instance of meta data repository
    MetaDataRepositoryImpl metaDataRepositoryImpl = MetaDataRepositoryImpl(
        metaDataRemoteDatasource: metaDataRemoteDatasourceImpl);

    // create instance of meta data usecase
    MetaDataUsecase metaDataUsecase =
        MetaDataUsecase(metaDataRepository: metaDataRepositoryImpl);

    // get data of meta data
    Either<Failure, MetaDataEntity> dataResponse =
        await metaDataUsecase.getQuranMetaData();

    return dataResponse.fold((error) {
      return MetaDataEntity(
          ayatMetaEntity: AyatMetaEntity(numAyat: -1),
          surahListEntity: SurahListEntity(numSurah: -1, surahRefernce: []));
    }, (data) {
      return data;
    });
  }
}
