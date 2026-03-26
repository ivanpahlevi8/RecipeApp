import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/Home/data/model/meta_data_model.dart';
import 'package:dio/dio.dart';

abstract class MetaDataRemoteDatasource {
  Future<MetaDataModel> getMetaDataQuran();
}

class MetaDataRemoteDatasourceImpl implements MetaDataRemoteDatasource {
  // create dio object
  final Dio dio;

  const MetaDataRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<MetaDataModel> getMetaDataQuran() async {
    // get data response
    final response = await dio.get("https://api.alquran.cloud/v1/meta");

    // check for response
    if (response.statusCode == 200) {
      return MetaDataModel.fromJson(response.data['data']);
    } else {
      throw ServerException();
    }
  }
}
