import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quran_project/core/page/detail_scaffold_screen.dart';
import 'package:quran_project/core/page/main_scaffold_page.dart';
import 'package:quran_project/features/Home/presentation/page/home_page.dart';
import 'package:quran_project/features/Home/presentation/page/surah_detail_screen.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_entity.dart';
import 'package:quran_project/features/Sajadah/presentation/page/sajda_detail_page.dart';
import 'package:quran_project/features/Sajadah/presentation/page/sajda_page.dart';
import 'package:quran_project/features/Search/domain/entities/search_entity.dart';
import 'package:quran_project/features/Search/presentation/page/search_text_english_detail_page.dart';
import 'package:quran_project/features/Search/presentation/page/search_text_english_page.dart';
import 'package:quran_project/features/all_surah/presentation/page/all_surah_audio_page.dart';
import 'package:quran_project/features/all_surah/presentation/page/surah_audio_detail_page.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_entitiy.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_surah_entity.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_ayat_list_local_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_ayat_list_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_item_ayat_surah_local_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_item_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_item_translate_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_surah_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_translate_detail_ayat_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_translate_detail_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_translate_detail_surah_page.dart';
import 'package:quran_project/features/quran_juz/presentation/page/surah_item_list_page.dart';
import 'package:quran_project/features/quran_page_arabic/presentation/page/page_arabic_page.dart';
import 'package:quran_project/features/quran_page_translation/presentation/page/page_translation_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: Main.page,
          path: '/main',
          initial: true,
          children: [
            AutoRoute(
              page: Home.page,
              path: 'home',
              initial: true,
              children: [],
            ),
            AutoRoute(
              page: AllSurahAudioRoute.page,
              path: 'allSurahAudio',
              initial: false,
              children: [],
            ),
            AutoRoute(
              page: SearchTextEnglishRoute.page,
              path: 'searchTextEnglish',
              initial: false,
            ),
            AutoRoute(
              page: SajdaRoute.page,
              path: 'sajdaList',
              initial: false,
            ),
            AutoRoute(
              page: RouteTranslationRoute
                  .page, // this crazy auto route generator just change every page term into route, it should be PageTranslation lol :>
              path: 'pageTranslation',
              initial: false,
            ),
            AutoRoute(
              page: RouteArabicRoute.page,
              path: 'pageArabic',
              initial: false,
            ),
            AutoRoute(
              page: JuzItemRoute.page,
              path: 'juzItem',
              initial: false,
            ),
            AutoRoute(
              page: JuzItemTranslateRoute.page,
              path: 'juzItemTranslate',
              initial: false,
            ),
            AutoRoute(
              page: JuzItemAyatSurahLocalRoute.page,
              path: 'juzItemAyatSurahLocal',
              initial: false,
            ),
            AutoRoute(
              page: JuzAyatListLocalRoute.page,
              path: 'juzAyatListLocalRoute',
              initial: false,
            ),
          ],
        ),
        AutoRoute(
          page: DetailScaffoldRoute.page,
          path: '/detail',
          children: [
            AutoRoute(
              page: SurahDetailRoute.page,
              path: 'surah-detail',
            ),
            AutoRoute(
              page: SurahAudioDetailRoute.page,
              path: 'surah-audio-detail',
            ),
            AutoRoute(
              page: SearchTextEnglishDetailRoute.page,
              path: 'search-text-english-detail',
            ),
            AutoRoute(
              page: SajdaDetailRoute.page,
              path: "sajda-detail",
            ),
            AutoRoute(
              page: JuzSurahRoute.page,
              path: 'juzSurah',
            ),
            AutoRoute(
              page: SurahItemListRoute.page,
              path: 'surahItemList',
            ),
            AutoRoute(
              page: JuzAyatListRoute.page,
              path: 'juzAyatItemList',
            ),
            AutoRoute(
              page: JuzTranslateDetailRoute.page,
              path: 'juzTranslateDetail',
            ),
            AutoRoute(
              page: JuzTranslateDetailSurahRoute.page,
              path: 'juzTranslateDetailSurah',
            ),
            AutoRoute(
              page: JuzTranslateDetailAyatRoute.page,
              path: 'juzTranslateDetailAyat',
            )
          ],
        ),
      ];
}
