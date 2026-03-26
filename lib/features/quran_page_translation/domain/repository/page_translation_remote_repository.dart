import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_entity.dart';

abstract class PageTranslationRemoteRepository {
  Future<Either<Failure, PageTranslationEntity>> getPageTranslation({
    required int pageNum,
  });
}
