import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_translate_remote_repository.dart';

class JuzItemTranslateUsecase {
  // createinstance of repository
  final JuzItemTranslateRemoteRepository juzItemTranslateRemoteRepository;

  // init instance
  const JuzItemTranslateUsecase({
    required this.juzItemTranslateRemoteRepository,
  });

  // function to get juz item translate
  Future<Either<Failure, JuzItemDataEntity>> getJuzTranslate(int juzNum) async {
    // get data
    Either<Failure, JuzItemDataEntity> getData =
        await juzItemTranslateRemoteRepository.getJuz(juzNum);

    // return data
    return getData;
  }
}
