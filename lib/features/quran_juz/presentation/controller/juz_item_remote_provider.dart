import 'package:dio/dio.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_remote_datasource.dart';
import 'package:quran_project/features/quran_juz/data/repository/JuzItemRemoteRepositoryImpl.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_remote_repository.dart';
import 'package:quran_project/features/quran_juz/domain/usecase/juz_item_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'juz_item_remote_provider.g.dart';

@riverpod
class JuzItemRemote extends _$JuzItemRemote {
  @override
  Future<JuzItemDataEntity?> build() async {
    return null;
  }

  // create function to init data
  Future<void> initData({required int juzNum}) async {
    // update state into loading state
    state = AsyncValue.loading();

    try {
      // get data
      final JuzItemDataEntity getData = await _getDataJuzItem(juzNum: juzNum);

      // update state into data state
      print("Set state to data state...");
      state = AsyncValue.data(
        getData,
      );
    } catch (error, stackTrace) {
      // update state into error state
      state = AsyncValue.error(error, stackTrace);
    }
  }

  // create function to get data
  Future<JuzItemDataEntity> _getDataJuzItem({required int juzNum}) async {
    // create datasource instance
    final JuzItemRemoteDatasource juzItemRemoteDatasource =
        JuzItemRemoteDatasourceImpl(dio: Dio());

    // create repository instance
    final JuzItemRemoteRepository juzItemRemoteRepository =
        JuzItemRemoteRepositoryImpl(
            juzItemRemoteDatasource: juzItemRemoteDatasource);

    // create usecase instance
    final JuzItemUsecase juzItemUsecase =
        JuzItemUsecase(juzItemRemoteRepository: juzItemRemoteRepository);

    // get data
    final getData = await juzItemUsecase.getJuzItemData(juzNum: juzNum);

    // check for data
    return getData.fold((error) {
      throw ServerException();
    }, (data) {
      return data;
    });
  }
}
