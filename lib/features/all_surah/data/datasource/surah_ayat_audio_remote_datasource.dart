import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/all_surah/data/model/surah_audio_meta_model.dart';

abstract class SurahAyatAudioRemoteDatasource {
  Future<SurahAudioMetaModel> getSurahAudioDetail({
    required String surahNumber,
  });
}

class SurahAyatAudioRemoteDatasourceImpl
    implements SurahAyatAudioRemoteDatasource {
  // create instance of DIO
  final Dio dio;

  const SurahAyatAudioRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<SurahAudioMetaModel> getSurahAudioDetail({
    required String surahNumber,
  }) async {
    // do request
    var response = await dio
        .get("https://api.alquran.cloud/v1/surah/$surahNumber/ar.alafasy");

    // check for response
    if (response.statusCode == 200) {
      return SurahAudioMetaModel.fromJson(response.data['data']);
    } else {
      throw ServerException();
    }
  }
}
