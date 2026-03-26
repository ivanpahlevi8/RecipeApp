import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_translation/data/datasource/page_translation_remote_datasource.dart';
import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_entity.dart';
import 'package:quran_project/features/quran_page_translation/domain/repository/page_translation_remote_repository.dart';

class PageTranslationRemoteRepositoryImpl
    implements PageTranslationRemoteRepository {
  // create data source instance
  final PageTranslationRemoteDatasource pageTranslationRemoteDatasource;

  // create constructor
  const PageTranslationRemoteRepositoryImpl({
    required this.pageTranslationRemoteDatasource,
  });

  @override
  Future<Either<Failure, PageTranslationEntity>> getPageTranslation({
    required int pageNum,
  }) async {
    try {
      print("CHECK: TRYING GET DATA ON REPO");
      // get data
      final getData = await pageTranslationRemoteDatasource.getPageTranslation(
        page: pageNum,
      );

      print("CHECK : SUCCESS GETTING DATA ON REPO");

      // return data
      return Right(getData);
    } on ServerException {
      // get error message
      final errorMsg =
          ServerFailure(errorMessage: "Error when getting data...");

      return Left(errorMsg);
    }
  }
}
