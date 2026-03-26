import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_data_list_entity.dart';
import 'package:quran_project/features/all_surah/domain/repository/all_surah_repository.dart';

class AllSurahUsecase {
  // create instance of all surah repository
  final AllSurahRepository allSurahRepository;

  const AllSurahUsecase({
    required this.allSurahRepository,
  });

  Future<Either<Failure, SurahDataListEntity>> getAllSurah() async {
    return await allSurahRepository.getAllSurah();
  }
}
