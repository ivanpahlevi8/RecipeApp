import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/quran_page_arabic/data/models/page_arabic_model.dart';

abstract class PageArabicRemoteDatasource {
  Future<PageArabicModel> getPageArabic({
    required int pageNum,
  });
}

class PageArabicRemoteDatasourceImpl implements PageArabicRemoteDatasource {
  // create dio instance
  final Dio dio;

  const PageArabicRemoteDatasourceImpl({
    required this.dio,
  });

  @override
  Future<PageArabicModel> getPageArabic({required int pageNum}) async {
    // do request
    final response = await dio.get(
      "https://api.alquran.cloud/v1/page/$pageNum/quran-uthmani",
    );

    // check for response
    if (response.statusCode == 200) {
      // get data
      final PageArabicModel getData = PageArabicModel.fromJson(
        response.data['data'],
      );

      // return data
      return getData;
    } else {
      // throw an error
      throw ServerException();
    }
  }
}
