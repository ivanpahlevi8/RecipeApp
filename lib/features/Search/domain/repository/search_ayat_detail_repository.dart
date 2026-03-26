import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/domain/entities/ayat_detail_search_entity.dart';

abstract class SearchAyatDetailRepository {
  Future<Either<Failure, AyatDetailSearchEntity>> getSearchAyatDetail({
    required String ayatId,
  });
}
