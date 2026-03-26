import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/quran_page_translation/data/model/page_translation_model.dart';

abstract class PageTranslationRemoteDatasource {
  Future<PageTranslationModel> getPageTranslation({
    required int page,
  });
}

class PageTranslationRemoteDatasourceImpl
    implements PageTranslationRemoteDatasource {
  // create dio instance
  final Dio dio;

  // create constructor
  const PageTranslationRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<PageTranslationModel> getPageTranslation({required int page}) async {
    // do request
    print("CHECK : STARTING REQUEST ON URL");
    final response = await dio.get(
      "https://api.alquran.cloud/v1/page/$page/en.asad",
    );

    print("CHECK : DONE REQUESTING ON URL");

    // check for response'
    if (response.statusCode == 200) {
      try {
        print("CHECK : TRYING PARSE RESPONSE");
        final parsed = PageTranslationModel.fromJson(response.data['data']);
        print("CHECK : SUCCESS PARSE RESPONSE");
        return parsed;
      } catch (e, st) {
        print("CHECK : ERROR PARSING RESPONSE, ${st.toString()}");
        print(e);
        rethrow; // Let repository handle the error
      }
    } else {
      throw ServerException();
    }
  }
}
