import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/Search/data/models/search_data_transfer_model.dart';

abstract class SearchTextEnglishVersionDatasource {
  Future<SearchDataTransferModel> searchTextQuran({required String text});
}

class SearchTextEnglishVersionDatasourceImpl
    implements SearchTextEnglishVersionDatasource {
  // create dio instance
  final Dio dio;

  const SearchTextEnglishVersionDatasourceImpl({
    required this.dio,
  });

  @override
  Future<SearchDataTransferModel> searchTextQuran(
      {required String text}) async {
    // do request
    var response = await dio.get(
      "https://api.alquran.cloud/v1/search/$text/all/en",
    );

    // check for response
    if (response.statusCode == 200) {
      // success reponse, parse data
      SearchDataTransferModel searchDataTransferModel =
          SearchDataTransferModel.fromJson(
        response.data['data'],
      );

      // return data response
      return searchDataTransferModel;
    } else {
      throw ServerException();
    }
  }
}
