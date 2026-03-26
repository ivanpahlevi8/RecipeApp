import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_data_model.dart';

abstract class JuzItemTranslateRemoteDatasource {
  Future<JuzItemDataModel> getJuzItemTranslate({
    required int juzNum,
  });
}

class JuzItemTranslateRemoteDatasourceImpl
    implements JuzItemTranslateRemoteDatasource {
  // create dio instance
  final Dio dio;

  // initiate class instace
  const JuzItemTranslateRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<JuzItemDataModel> getJuzItemTranslate({required int juzNum}) async {
    // do dio request
    final response =
        await dio.get("https://api.alquran.cloud/v1/juz/$juzNum/en.asad");

    // check fo response
    if (response.statusCode == 200) {
      // get data
      final getData = response.data;

      // return juz item ayat entity
      return JuzItemDataModel.fromJson(getData['data']);
    } else {
      // throw an exception
      throw ServerException();
    }
  }
}
