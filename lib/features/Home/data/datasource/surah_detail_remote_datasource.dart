import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/Home/data/model/surah_detail_model.dart';

abstract class SurahDetailRemoteDatasource {
  Future<SurahDetailModel> getSurahDetailModel({
    required String surahNumber,
  });
}

class SurahDetailRemoteDatasourceImpl implements SurahDetailRemoteDatasource {
  // craete dio instance
  final Dio dio;

  const SurahDetailRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<SurahDetailModel> getSurahDetailModel(
      {required String surahNumber}) async {
    // create url request
    String urlRequest = "https://api.alquran.cloud/v1/surah/$surahNumber";

    // do request
    var response = await dio.get(urlRequest);

    // check for response
    if (response.statusCode == 200) {
      return SurahDetailModel.fromJson(response.data['data']);
    } else {
      throw ServerException();
    }
  }
}
