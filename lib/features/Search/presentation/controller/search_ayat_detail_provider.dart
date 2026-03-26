import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Search/data/datasource/search_ayat_detail_datasource.dart';
import 'package:quran_project/features/Search/data/repository/search_ayat_detail_repository_impl.dart';
import 'package:quran_project/features/Search/domain/entities/ayat_detail_search_entity.dart';
import 'package:quran_project/features/Search/domain/usecase/search_ayat_detail_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_ayat_detail_provider.g.dart';

@riverpod
class SearchAyatDetail extends _$SearchAyatDetail {
  @override
  Future<AyatDetailSearchEntity?> build() async {
    return null;
  }

  // create function to search state
  Future<void> searchState({required String ayatNumber}) async {
    state = AsyncValue.loading();

    try {
      // get data
      AyatDetailSearchEntity getData =
          await _searchAyat(ayatNumber: ayatNumber);

      // update state to data
      state = AsyncValue.data(getData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create function to search ayat detail
  Future<AyatDetailSearchEntity> _searchAyat(
      {required String ayatNumber}) async {
    // create instance of datasource
    SearchAyatDetailDatasourceImpl searchAyatDetailDatasource =
        SearchAyatDetailDatasourceImpl(dio: Dio());

    // create instance of repository
    SearchAyatDetailRepositoryImpl searchAyatDetailRepository =
        SearchAyatDetailRepositoryImpl(
            searchAyatDetailDatasource: searchAyatDetailDatasource);

    // create instance of usecase
    SearchAyatDetailUsecase searchAyatDetailUsecase = SearchAyatDetailUsecase(
        searchAyatDetailRepository: searchAyatDetailRepository);

    // get data
    Either<Failure, AyatDetailSearchEntity> getData =
        await searchAyatDetailUsecase.getAyatDetailSearch(
            ayatNumber: ayatNumber);

    // return data
    return getData.fold((error) {
      throw ServerFailure(errorMessage: "Error : ${error.errorMessage}");
    }, (data) {
      return data;
    });
  }
}
