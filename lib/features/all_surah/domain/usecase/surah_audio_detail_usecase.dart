import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_audio_meta_entity.dart';
import 'package:quran_project/features/all_surah/domain/repository/surah_audio_detail_repository.dart';

class SurahAudioDetailUsecase {
  // create instance of surah audio detail repository
  final SurahAudioDetailRepository surahAudioDetailRepository;

  const SurahAudioDetailUsecase({
    required this.surahAudioDetailRepository,
  });

  Future<Either<Failure, SurahAudioMetaEntity>> getSurahAudio({
    required String surahNumber,
  }) async {
    return await surahAudioDetailRepository.getSurahAyatAudioDetail(
        surahNumber: surahNumber);
  }
}
