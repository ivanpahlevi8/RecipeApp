import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/domain/entities/search_data_transfer_entity.dart';
import 'package:quran_project/features/Search/domain/repository/search_text_english_version_repository.dart';

class SearchTextEnglishUsecase {
  // create repository instance
  final SearchTextEnglishVersionRepository searchTextEnglishVersionRepository;

  const SearchTextEnglishUsecase({
    required this.searchTextEnglishVersionRepository,
  });

  Future<Either<Failure, SearchDataTransferEntity>> searchQuranText(
      {required String text}) async {
    return await searchTextEnglishVersionRepository.searchQuranText(text: text);
  }
}
