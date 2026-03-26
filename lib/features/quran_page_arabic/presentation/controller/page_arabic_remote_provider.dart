import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_arabic/data/datasource/page_arabic_remote_datasource.dart';
import 'package:quran_project/features/quran_page_arabic/data/repository/page_arabic_remote_repository_impl.dart';
import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_entity.dart';
import 'package:quran_project/features/quran_page_arabic/domain/usecase/page_arabic_remote_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'page_arabic_remote_provider.g.dart';

@riverpod
class PageArabicRemoteProvider extends _$PageArabicRemoteProvider {
  @override
  Future<List<PageArabicEntity>> build() async {
    return [];
  }

  // function to get single quran
  Future<void> getSinglePage({
    required int pageNum,
  }) async {
    // get previous state
    final prevState = state;

    // get list of data from previous state
    final List<PageArabicEntity> listPageArabic = prevState.value ?? [];

    // set state to loading state
    state = AsyncValue.loading();

    try {
      // get data
      final PageArabicEntity getData =
          await _getSingleQuranPage(pageNum: pageNum);

      // update state into data state
      state = AsyncValue.data(
        [...listPageArabic, getData],
      );
    } catch (error, stackTrace) {
      // update state into error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // function to init quran page
  Future<void> initQuranPage() async {
    // set state to loading state
    state = AsyncValue.loading();

    try {
      // create variable to hold data
      final List<PageArabicEntity> listQuranPageArabic = [];

      // do request for 3 pages
      for (int i = 1; i <= 3; i++) {
        // get single data
        var getData = await _getSingleQuranPage(pageNum: i);

        // add to list data
        listQuranPageArabic.add(getData);
      }

      // update state to data state
      state = AsyncValue.data(listQuranPageArabic);
    } catch (error, stackTrace) {
      // update state to error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create function to get single page of quran page arabic
  Future<PageArabicEntity> _getSingleQuranPage({
    required int pageNum,
  }) async {
    // create datasource instance
    final PageArabicRemoteDatasourceImpl pageArabicRemoteDatasourceImpl =
        PageArabicRemoteDatasourceImpl(dio: Dio());

    // create remote repository instance
    final PageArabicRemoteRepositoryImpl pageArabicRemoteRepositoryImpl =
        PageArabicRemoteRepositoryImpl(
            pageArabicRemoteDatasource: pageArabicRemoteDatasourceImpl);

    // create remote usecase instance
    final PageArabicRemoteUsecase pageArabicRemoteUsecase =
        PageArabicRemoteUsecase(
            pageArabicRemoteRepository: pageArabicRemoteRepositoryImpl);

    // get data from usecase
    Either<Failure, PageArabicEntity> getData =
        await pageArabicRemoteUsecase.getPageArabic(pageNum: pageNum);

    // return data
    return getData.fold((error) {
      throw ServerException();
    }, (data) {
      return data;
    });
  }
}
