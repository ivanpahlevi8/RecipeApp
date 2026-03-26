import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_entity.dart';

abstract class PageArabicRemoteRepository {
  Future<Either<Failure, PageArabicEntity>> getPageArabic({
    required int pageNum,
  });
}
