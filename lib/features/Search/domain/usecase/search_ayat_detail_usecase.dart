import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/domain/entities/ayat_detail_search_entity.dart';
import 'package:quran_project/features/Search/domain/repository/search_ayat_detail_repository.dart';

class SearchAyatDetailUsecase {
  // create search ayat detail repository
  final SearchAyatDetailRepository searchAyatDetailRepository;

  const SearchAyatDetailUsecase({
    required this.searchAyatDetailRepository,
  });

  Future<Either<Failure, AyatDetailSearchEntity>> getAyatDetailSearch({
    required String ayatNumber,
  }) async {
    return searchAyatDetailRepository.getSearchAyatDetail(ayatId: ayatNumber);
  }
}
