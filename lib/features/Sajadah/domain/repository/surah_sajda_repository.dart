import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_list_entity.dart';

abstract class SurahSajdaRepository {
  Future<Either<Failure, AyatSajdaListEntity>> getAyatsSajda();
}
