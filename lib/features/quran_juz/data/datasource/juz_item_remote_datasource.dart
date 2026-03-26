import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_data_model.dart';

abstract class JuzItemRemoteDatasource {
  Future<JuzItemDataModel> getJuzItemDataModel({
    required int juzNumber,
  });
}

class JuzItemRemoteDatasourceImpl implements JuzItemRemoteDatasource {
  // create dio instance
  final Dio dio;

  const JuzItemRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<JuzItemDataModel> getJuzItemDataModel({
    required int juzNumber,
  }) async {
    // do request
    final response = await dio.get(
      "https://api.alquran.cloud/v1/juz/$juzNumber/quran-uthmani",
    );

    // check for response
    if (response.statusCode == 200) {
      // get data
      final getData = response.data;

      // return data
      return JuzItemDataModel.fromJson(
        getData['data'],
      );
    } else {
      throw ServerException();
    }
  }
}
