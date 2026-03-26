import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Home/domain/entities/surah_detail_entity.dart';

abstract class SurahDetailRepository {
  Future<Either<Failure, SurahDetailEntity>> getSurahDetail(
      {required int surahNumber});
}
