import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/data/datasource/search_text_english_version_datasource.dart';
import 'package:quran_project/features/Search/data/repository/search_text_english_version_repository_impl.dart';
import 'package:quran_project/features/Search/domain/entities/search_data_transfer_entity.dart';
import 'package:quran_project/features/Search/domain/usecase/search_text_english_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_text_english_provider.g.dart';

@riverpod
class SearchTextEnglish extends _$SearchTextEnglish {
  @override
  Future<SearchDataTransferEntity?> build() async {
    return null;
  }

  Future<void> searchDataText({required String text}) async {
    state = AsyncValue.loading();

    try {
      // get data
      SearchDataTransferEntity getData = await _searchData(text: text);

      // set state to data state
      state = AsyncValue.data(getData);
    } catch (error, stackTrace) {
      // set state to error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<SearchDataTransferEntity> _searchData({required String text}) async {
    // create instance of datasource
    SearchTextEnglishVersionDatasourceImpl searchTextEnglishVersionDatasource =
        SearchTextEnglishVersionDatasourceImpl(dio: Dio());

    // create instanc of repository
    SearchTextEnglishVersionRepositoryImpl searchTextEnglishVersionRepository =
        SearchTextEnglishVersionRepositoryImpl(
            datasource: searchTextEnglishVersionDatasource);

    // create instance of use case
    SearchTextEnglishUsecase searchTextEnglishUsecase =
        SearchTextEnglishUsecase(
            searchTextEnglishVersionRepository:
                searchTextEnglishVersionRepository);

    // get data from use case
    Either<Failure, SearchDataTransferEntity> getData =
        await searchTextEnglishUsecase.searchQuranText(text: text);

    // return response
    return getData.fold((error) {
      throw ServerFailure(
          errorMessage: "Error when getting data : ${error.errorMessage}");
    }, (data) {
      return data;
    });
  }
}
