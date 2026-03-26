import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_list_entity.dart';
import 'package:quran_project/features/Sajadah/domain/repository/surah_sajda_repository.dart';

class SurahSajdaUsecase {
  // create instance repository
  final SurahSajdaRepository surahSajdaRepository;

  const SurahSajdaUsecase({
    required this.surahSajdaRepository,
  });

  Future<Either<Failure, AyatSajdaListEntity>> getAyatsSajda() async {
    return surahSajdaRepository.getAyatsSajda();
  }
}
