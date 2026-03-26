import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_entity.dart';
import 'package:quran_project/features/quran_page_arabic/domain/repository/page_arabic_remote_repository.dart';

class PageArabicRemoteUsecase {
  // create page arabic remote repository
  final PageArabicRemoteRepository pageArabicRemoteRepository;

  const PageArabicRemoteUsecase({
    required this.pageArabicRemoteRepository,
  });

  Future<Either<Failure, PageArabicEntity>> getPageArabic({
    required int pageNum,
  }) async {
    return await pageArabicRemoteRepository.getPageArabic(
      pageNum: pageNum,
    );
  }
}
