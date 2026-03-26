import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_data_list_entity.dart';

abstract class AllSurahRepository {
  Future<Either<Failure, SurahDataListEntity>> getAllSurah();
}
