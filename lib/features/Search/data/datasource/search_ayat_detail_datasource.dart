import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/Search/data/models/ayat_detail_search_model.dart';

abstract class SearchAyatDetailDatasource {
  Future<AyatDetailSearchModel> getAyatDetailSearch({
    required String ayatNumber,
  });
}

class SearchAyatDetailDatasourceImpl implements SearchAyatDetailDatasource {
  // create dio instance
  final Dio dio;

  const SearchAyatDetailDatasourceImpl({
    required this.dio,
  });

  @override
  Future<AyatDetailSearchModel> getAyatDetailSearch(
      {required String ayatNumber}) async {
    // do request
    var response = await dio.get(
      "https://api.alquran.cloud/v1/ayah/$ayatNumber/ar.alafasy",
    );

    // check for response
    if (response.statusCode == 200) {
      // return model response
      return AyatDetailSearchModel.fromJson(
        response.data['data'],
      );
    } else {
      throw ServerException();
    }
  }
}
