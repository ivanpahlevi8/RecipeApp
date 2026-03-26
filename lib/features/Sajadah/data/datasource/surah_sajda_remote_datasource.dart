import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/Sajadah/data/models/ayat_sajda_list_model.dart';

abstract class SurahSajdaRemoteDatasource {
  Future<AyatSajdaListModel> getAyatsSajda();
}

class SurahSajdaRemoteDatasourceImpl implements SurahSajdaRemoteDatasource {
  // create dio instance
  final Dio dio;

  const SurahSajdaRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<AyatSajdaListModel> getAyatsSajda() async {
    // do request
    final response = await dio.get(
      "https://api.alquran.cloud/v1/sajda/en.asad",
    );

    // check for response
    if (response.statusCode == 200) {
      // get data
      final getData = AyatSajdaListModel.fromJson(
        response.data['data'],
      );

      // return data
      return getData;
    } else {
      throw ServerException();
    }
  }
}
