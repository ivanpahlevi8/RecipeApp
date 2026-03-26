import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/data/datasource/search_ayat_detail_datasource.dart';
import 'package:quran_project/features/Search/domain/entities/ayat_detail_search_entity.dart';
import 'package:quran_project/features/Search/domain/repository/search_ayat_detail_repository.dart';

class SearchAyatDetailRepositoryImpl implements SearchAyatDetailRepository {
  // create instance of search ayat detail datasource
  final SearchAyatDetailDatasource searchAyatDetailDatasource;

  const SearchAyatDetailRepositoryImpl({
    required this.searchAyatDetailDatasource,
  });

  @override
  Future<Either<Failure, AyatDetailSearchEntity>> getSearchAyatDetail(
      {required String ayatId}) async {
    try {
      // get data
      AyatDetailSearchEntity getData = await searchAyatDetailDatasource
          .getAyatDetailSearch(ayatNumber: ayatId);

      // return data
      return Right(getData);
    } on ServerException {
      return Left(ServerFailure(
          errorMessage: "Error when getting get ayat search detail"));
    }
  }
}
