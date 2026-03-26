import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_entity.dart';
import 'package:quran_project/features/quran_page_translation/domain/repository/page_translation_remote_repository.dart';

class PageTranslationRemoteUsecase {
  // create instance for page translation repository
  final PageTranslationRemoteRepository pageTranslationRemoteRepository;

  // create constructor
  const PageTranslationRemoteUsecase({
    required this.pageTranslationRemoteRepository,
  });

  // create function to get page translation
  Future<Either<Failure, PageTranslationEntity>> getPageTranslation({
    required int pageNum,
  }) async {
    return await pageTranslationRemoteRepository.getPageTranslation(
      pageNum: pageNum,
    );
  }
}
