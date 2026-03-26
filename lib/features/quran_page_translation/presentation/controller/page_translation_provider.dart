import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_page_translation/data/datasource/page_translation_remote_datasource.dart';
import 'package:quran_project/features/quran_page_translation/data/repository/page_translation_remote_repository_impl.dart';
import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_entity.dart';
import 'package:quran_project/features/quran_page_translation/domain/usecase/page_translation_remote_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'page_translation_provider.g.dart';

@riverpod
class PageTranslation extends _$PageTranslation {
  @override
  Future<List<PageTranslationEntity>> build() async {
    return [];
  }

  // function to get data
  Future<void> getPageTranslation({
    required int pageNum,
  }) async {
    // get previous state
    final prevState = state;

    // get list data
    final List<PageTranslationEntity> listData = prevState.value ?? [];

    // set state to loading state
    state = AsyncValue.loading();

    try {
      // get data
      final getData = await _getDataPageTranslation(
        pageNum: pageNum,
      );

      // update state into data state
      state = AsyncValue.data(
        [...listData, getData],
      );
    } catch (error, stackTrace) {
      // update state into error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create function to init page
  Future<void> initPages() async {
    // set state to loading state
    state = AsyncValue.loading();

    try {
      final List<PageTranslationEntity> data = [];

      for (int i = 1; i <= 3; i++) {
        print("CHECK : ITERATE ON $i");
        // get data
        final getData = await _getDataPageTranslation(pageNum: i);

        // put data on list
        data.add(getData);
      }

      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      // update state into error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create function to get data
  Future<PageTranslationEntity> _getDataPageTranslation({
    required int pageNum,
  }) async {
    // create data source instance
    final PageTranslationRemoteDatasourceImpl
        pageTranslationRemoteDatasourceImpl =
        PageTranslationRemoteDatasourceImpl(dio: Dio());

    // create repository instance
    final PageTranslationRemoteRepositoryImpl
        pageTranslationRemoteRepositoryImpl =
        PageTranslationRemoteRepositoryImpl(
            pageTranslationRemoteDatasource:
                pageTranslationRemoteDatasourceImpl);

    // create usecase instance
    final PageTranslationRemoteUsecase pageTranslationRemoteUsecase =
        PageTranslationRemoteUsecase(
            pageTranslationRemoteRepository:
                pageTranslationRemoteRepositoryImpl);

    // get data
    print("CHECK: START GETTING DATA...");
    Either<Failure, PageTranslationEntity> getData =
        await pageTranslationRemoteUsecase.getPageTranslation(pageNum: pageNum);

    // return data
    return getData.fold((error) {
      print("ERROR WHEN GETTING DATA...");
      throw ServerException();
    }, (data) {
      print("SUCCESS GETTING DATA...");
      return data;
    });
  }
}
