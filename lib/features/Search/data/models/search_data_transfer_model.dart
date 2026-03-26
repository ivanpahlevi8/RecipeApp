import 'package:quran_project/features/Search/data/models/search_model.dart';
import 'package:quran_project/features/Search/domain/entities/search_data_transfer_entity.dart';

class SearchDataTransferModel extends SearchDataTransferEntity {
  SearchDataTransferModel({
    required super.count,
    required super.searchEntity,
  });

  factory SearchDataTransferModel.fromJson(Map<String, dynamic> jsonData) {
    // get search entity list
    List<SearchModel> searchEntity =
        ((jsonData['matches'] ?? []) as List<dynamic>).map((data) {
      return SearchModel.fromJson(data);
    }).toList();

    return SearchDataTransferModel(
      count: jsonData['count'],
      searchEntity: searchEntity,
    );
  }
}
