import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quran_project/features/quran_juz/data/collections/juz_item_ayat_collection.dart';
import 'package:quran_project/features/quran_juz/data/collections/juz_item_ayat_surah_collection.dart';

final GetIt sl = GetIt.instance; // Service locator instance

Future<void> setupServiceLocator() async {
  // Initialize Isar only once
  final dir = await getApplicationSupportDirectory();
  final isar = await Isar.open(
    [JuzItemAyatSurahCollectionSchema, JuzItemAyatCollectionSchema],
    directory: dir.path,
  );

  //Register Isar instance in GetIt
  sl.registerSingleton<Isar>(isar);

  sl.registerLazySingleton<AudioPlayer>(() => AudioPlayer());
}
