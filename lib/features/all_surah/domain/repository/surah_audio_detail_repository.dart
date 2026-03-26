import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_audio_meta_entity.dart';

abstract class SurahAudioDetailRepository {
  Future<Either<Failure, SurahAudioMetaEntity>> getSurahAyatAudioDetail({
    required String surahNumber,
  });
}
