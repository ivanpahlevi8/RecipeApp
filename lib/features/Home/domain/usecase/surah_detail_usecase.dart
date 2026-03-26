import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Home/data/repository/surah_detail_repository_impl.dart';
import 'package:quran_project/features/Home/domain/entities/surah_detail_entity.dart';

class SurahDetailUsecase {
  // create instance of surah detail repository
  final SurahDetailRepositoryImpl surahDetailRepository;

  const SurahDetailUsecase({required this.surahDetailRepository});

  Future<Either<Failure, SurahDetailEntity>> getSurahDetail({
    required int surahNumber,
  }) async {
    return await surahDetailRepository.getSurahDetail(surahNumber: surahNumber);
  }
}
