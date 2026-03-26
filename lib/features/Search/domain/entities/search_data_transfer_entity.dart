import 'package:quran_project/features/Search/domain/entities/search_entity.dart';

class SearchDataTransferEntity {
  final int count;
  final List<SearchEntity> searchEntity;

  const SearchDataTransferEntity({
    required this.count,
    required this.searchEntity,
  });
}
