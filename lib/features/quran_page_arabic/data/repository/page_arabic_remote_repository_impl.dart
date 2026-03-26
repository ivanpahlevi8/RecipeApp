import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_arabic/data/datasource/page_arabic_remote_datasource.dart';
import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_entity.dart';
import 'package:quran_project/features/quran_page_arabic/domain/repository/page_arabic_remote_repository.dart';

class PageArabicRemoteRepositoryImpl implements PageArabicRemoteRepository {
  // create remote datasource instance
  final PageArabicRemoteDatasource pageArabicRemoteDatasource;

  const PageArabicRemoteRepositoryImpl({
    required this.pageArabicRemoteDatasource,
  });

  @override
  Future<Either<Failure, PageArabicEntity>> getPageArabic(
      {required int pageNum}) async {
    try {
      // get data
      final PageArabicEntity getData =
          await pageArabicRemoteDatasource.getPageArabic(
        pageNum: pageNum,
      );

      // return data
      return Right(getData);
    } on ServerException {
      // return exception
      return Left(ServerFailure(
          errorMessage: "Error when getting data quran page arabic"));
    }
  }
}
