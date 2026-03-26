import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/domain/entities/search_data_transfer_entity.dart';

abstract class SearchTextEnglishVersionRepository {
  Future<Either<Failure, SearchDataTransferEntity>> searchQuranText({
    required String text,
  });
}
