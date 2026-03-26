import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/all_surah/data/model/surah_data_list_model.dart';

abstract class AllSurahRemoteDatasource {
  Future<SurahDataListModel> getAllSurahList();
}

class AllSurahRemoteDatsourceImpl implements AllSurahRemoteDatasource {
  // create dio instance
  final Dio dio;

  const AllSurahRemoteDatsourceImpl({
    required this.dio,
  });

  @override
  Future<SurahDataListModel> getAllSurahList() async {
    // create request
    var response = await dio.get("https://api.alquran.cloud/v1/surah");

    // check for response
    if (response.statusCode == 200) {
      return SurahDataListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
