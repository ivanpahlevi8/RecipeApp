import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/data/datasource/surah_ayat_audio_remote_datasource.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_audio_meta_entity.dart';
import 'package:quran_project/features/all_surah/domain/repository/surah_audio_detail_repository.dart';

class SurahAudioDetailRepositoryImpl implements SurahAudioDetailRepository {
  // create instance of datasource
  final SurahAyatAudioRemoteDatasource surahAyatAudioRemoteDatasource;

  const SurahAudioDetailRepositoryImpl({
    required this.surahAyatAudioRemoteDatasource,
  });

  @override
  Future<Either<Failure, SurahAudioMetaEntity>> getSurahAyatAudioDetail(
      {required String surahNumber}) async {
    try {
      // get data
      var data = await surahAyatAudioRemoteDatasource.getSurahAudioDetail(
          surahNumber: surahNumber);

      return Right(data);
    } on ServerException {
      return Left(ServerFailure(
          errorMessage: "Error when getting data detail surah audio"));
    }
  }
}
