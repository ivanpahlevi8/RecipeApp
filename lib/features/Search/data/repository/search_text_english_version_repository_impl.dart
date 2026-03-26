import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/data/datasource/search_text_english_version_datasource.dart';
import 'package:quran_project/features/Search/domain/entities/search_data_transfer_entity.dart';
import 'package:quran_project/features/Search/domain/repository/search_text_english_version_repository.dart';

class SearchTextEnglishVersionRepositoryImpl
    implements SearchTextEnglishVersionRepository {
  // create instance of datasource
  final SearchTextEnglishVersionDatasource datasource;

  const SearchTextEnglishVersionRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, SearchDataTransferEntity>> searchQuranText(
      {required String text}) async {
    try {
      // get data
      SearchDataTransferEntity getData =
          await datasource.searchTextQuran(text: text);

      // return data
      return Right(getData);
    } on ServerException {
      // create server failure instance of exception
      ServerFailure error =
          ServerFailure(errorMessage: "Error when getting data text to search");

      // return error
      return Left(error);
    }
  }
}
