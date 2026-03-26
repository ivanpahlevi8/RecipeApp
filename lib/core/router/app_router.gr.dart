// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
  // ignore: unused_element
  _$AppRouter({super.navigatorKey});

  @override
  final Map<String, PageFactory> pagesMap = {
    AllSurahAudioRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const AllSurahAudioPage(),
      );
    },
    DetailScaffoldRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const DetailScaffoldScreen(),
      );
    },
    Home.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const HomePage(),
      );
    },
    JuzAyatListLocalRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const JuzAyatListLocalPage(),
      );
    },
    JuzAyatListRoute.name: (routeData) {
      final args = routeData.argsAs<JuzAyatListRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: JuzAyatListPage(
          key: args.key,
          ayatList: args.ayatList,
        ),
      );
    },
    JuzItemAyatSurahLocalRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const JuzItemAyatSurahLocalPage(),
      );
    },
    JuzItemRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const JuzItemPage(),
      );
    },
    JuzItemTranslateRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const JuzItemTranslatePage(),
      );
    },
    JuzSurahRoute.name: (routeData) {
      final args = routeData.argsAs<JuzSurahRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: JuzSurahPage(
          key: args.key,
          juzNumber: args.juzNumber,
        ),
      );
    },
    JuzTranslateDetailAyatRoute.name: (routeData) {
      final args = routeData.argsAs<JuzTranslateDetailAyatRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: JuzTranslateDetailAyatPage(
          key: args.key,
          itemAyatEntity: args.itemAyatEntity,
        ),
      );
    },
    JuzTranslateDetailRoute.name: (routeData) {
      final args = routeData.argsAs<JuzTranslateDetailRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: JuzTranslateDetailPage(
          key: args.key,
          juzNumber: args.juzNumber,
        ),
      );
    },
    JuzTranslateDetailSurahRoute.name: (routeData) {
      final args = routeData.argsAs<JuzTranslateDetailSurahRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: JuzTranslateDetailSurahPage(
          key: args.key,
          surahListEntity: args.surahListEntity,
        ),
      );
    },
    Main.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const MainScaffoldPage(),
      );
    },
    RouteArabicRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const PageArabicPage(),
      );
    },
    RouteTranslationRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const PageTranslationPage(),
      );
    },
    SajdaDetailRoute.name: (routeData) {
      final args = routeData.argsAs<SajdaDetailRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: SajdaDetailPage(
          key: args.key,
          ayatSajdaEntity: args.ayatSajdaEntity,
        ),
      );
    },
    SajdaRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SajdaPage(),
      );
    },
    SearchTextEnglishDetailRoute.name: (routeData) {
      final args = routeData.argsAs<SearchTextEnglishDetailRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: SearchTextEnglishDetailPage(
          key: args.key,
          searchEntity: args.searchEntity,
        ),
      );
    },
    SearchTextEnglishRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SearchTextEnglishPage(),
      );
    },
    SurahAudioDetailRoute.name: (routeData) {
      final args = routeData.argsAs<SurahAudioDetailRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: SurahAudioDetailPage(
          key: args.key,
          surahNumber: args.surahNumber,
        ),
      );
    },
    SurahDetailRoute.name: (routeData) {
      final args = routeData.argsAs<SurahDetailRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: SurahDetailScreen(
          key: args.key,
          surahNumber: args.surahNumber,
        ),
      );
    },
    SurahItemListRoute.name: (routeData) {
      final args = routeData.argsAs<SurahItemListRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: SurahItemListPage(
          key: args.key,
          surahList: args.surahList,
        ),
      );
    },
  };
}

/// generated route for
/// [AllSurahAudioPage]
class AllSurahAudioRoute extends PageRouteInfo<void> {
  const AllSurahAudioRoute({List<PageRouteInfo>? children})
      : super(
          AllSurahAudioRoute.name,
          initialChildren: children,
        );

  static const String name = 'AllSurahAudioRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [DetailScaffoldScreen]
class DetailScaffoldRoute extends PageRouteInfo<void> {
  const DetailScaffoldRoute({List<PageRouteInfo>? children})
      : super(
          DetailScaffoldRoute.name,
          initialChildren: children,
        );

  static const String name = 'DetailScaffoldRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [HomePage]
class Home extends PageRouteInfo<void> {
  const Home({List<PageRouteInfo>? children})
      : super(
          Home.name,
          initialChildren: children,
        );

  static const String name = 'Home';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [JuzAyatListLocalPage]
class JuzAyatListLocalRoute extends PageRouteInfo<void> {
  const JuzAyatListLocalRoute({List<PageRouteInfo>? children})
      : super(
          JuzAyatListLocalRoute.name,
          initialChildren: children,
        );

  static const String name = 'JuzAyatListLocalRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [JuzAyatListPage]
class JuzAyatListRoute extends PageRouteInfo<JuzAyatListRouteArgs> {
  JuzAyatListRoute({
    Key? key,
    required List<JuzItemAyatEntitiy> ayatList,
    List<PageRouteInfo>? children,
  }) : super(
          JuzAyatListRoute.name,
          args: JuzAyatListRouteArgs(
            key: key,
            ayatList: ayatList,
          ),
          initialChildren: children,
        );

  static const String name = 'JuzAyatListRoute';

  static const PageInfo<JuzAyatListRouteArgs> page =
      PageInfo<JuzAyatListRouteArgs>(name);
}

class JuzAyatListRouteArgs {
  const JuzAyatListRouteArgs({
    this.key,
    required this.ayatList,
  });

  final Key? key;

  final List<JuzItemAyatEntitiy> ayatList;

  @override
  String toString() {
    return 'JuzAyatListRouteArgs{key: $key, ayatList: $ayatList}';
  }
}

/// generated route for
/// [JuzItemAyatSurahLocalPage]
class JuzItemAyatSurahLocalRoute extends PageRouteInfo<void> {
  const JuzItemAyatSurahLocalRoute({List<PageRouteInfo>? children})
      : super(
          JuzItemAyatSurahLocalRoute.name,
          initialChildren: children,
        );

  static const String name = 'JuzItemAyatSurahLocalRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [JuzItemPage]
class JuzItemRoute extends PageRouteInfo<void> {
  const JuzItemRoute({List<PageRouteInfo>? children})
      : super(
          JuzItemRoute.name,
          initialChildren: children,
        );

  static const String name = 'JuzItemRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [JuzItemTranslatePage]
class JuzItemTranslateRoute extends PageRouteInfo<void> {
  const JuzItemTranslateRoute({List<PageRouteInfo>? children})
      : super(
          JuzItemTranslateRoute.name,
          initialChildren: children,
        );

  static const String name = 'JuzItemTranslateRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [JuzSurahPage]
class JuzSurahRoute extends PageRouteInfo<JuzSurahRouteArgs> {
  JuzSurahRoute({
    Key? key,
    required int juzNumber,
    List<PageRouteInfo>? children,
  }) : super(
          JuzSurahRoute.name,
          args: JuzSurahRouteArgs(
            key: key,
            juzNumber: juzNumber,
          ),
          initialChildren: children,
        );

  static const String name = 'JuzSurahRoute';

  static const PageInfo<JuzSurahRouteArgs> page =
      PageInfo<JuzSurahRouteArgs>(name);
}

class JuzSurahRouteArgs {
  const JuzSurahRouteArgs({
    this.key,
    required this.juzNumber,
  });

  final Key? key;

  final int juzNumber;

  @override
  String toString() {
    return 'JuzSurahRouteArgs{key: $key, juzNumber: $juzNumber}';
  }
}

/// generated route for
/// [JuzTranslateDetailAyatPage]
class JuzTranslateDetailAyatRoute
    extends PageRouteInfo<JuzTranslateDetailAyatRouteArgs> {
  JuzTranslateDetailAyatRoute({
    Key? key,
    required List<JuzItemAyatEntitiy> itemAyatEntity,
    List<PageRouteInfo>? children,
  }) : super(
          JuzTranslateDetailAyatRoute.name,
          args: JuzTranslateDetailAyatRouteArgs(
            key: key,
            itemAyatEntity: itemAyatEntity,
          ),
          initialChildren: children,
        );

  static const String name = 'JuzTranslateDetailAyatRoute';

  static const PageInfo<JuzTranslateDetailAyatRouteArgs> page =
      PageInfo<JuzTranslateDetailAyatRouteArgs>(name);
}

class JuzTranslateDetailAyatRouteArgs {
  const JuzTranslateDetailAyatRouteArgs({
    this.key,
    required this.itemAyatEntity,
  });

  final Key? key;

  final List<JuzItemAyatEntitiy> itemAyatEntity;

  @override
  String toString() {
    return 'JuzTranslateDetailAyatRouteArgs{key: $key, itemAyatEntity: $itemAyatEntity}';
  }
}

/// generated route for
/// [JuzTranslateDetailPage]
class JuzTranslateDetailRoute
    extends PageRouteInfo<JuzTranslateDetailRouteArgs> {
  JuzTranslateDetailRoute({
    Key? key,
    required int juzNumber,
    List<PageRouteInfo>? children,
  }) : super(
          JuzTranslateDetailRoute.name,
          args: JuzTranslateDetailRouteArgs(
            key: key,
            juzNumber: juzNumber,
          ),
          initialChildren: children,
        );

  static const String name = 'JuzTranslateDetailRoute';

  static const PageInfo<JuzTranslateDetailRouteArgs> page =
      PageInfo<JuzTranslateDetailRouteArgs>(name);
}

class JuzTranslateDetailRouteArgs {
  const JuzTranslateDetailRouteArgs({
    this.key,
    required this.juzNumber,
  });

  final Key? key;

  final int juzNumber;

  @override
  String toString() {
    return 'JuzTranslateDetailRouteArgs{key: $key, juzNumber: $juzNumber}';
  }
}

/// generated route for
/// [JuzTranslateDetailSurahPage]
class JuzTranslateDetailSurahRoute
    extends PageRouteInfo<JuzTranslateDetailSurahRouteArgs> {
  JuzTranslateDetailSurahRoute({
    Key? key,
    required List<JuzItemSurahEntity> surahListEntity,
    List<PageRouteInfo>? children,
  }) : super(
          JuzTranslateDetailSurahRoute.name,
          args: JuzTranslateDetailSurahRouteArgs(
            key: key,
            surahListEntity: surahListEntity,
          ),
          initialChildren: children,
        );

  static const String name = 'JuzTranslateDetailSurahRoute';

  static const PageInfo<JuzTranslateDetailSurahRouteArgs> page =
      PageInfo<JuzTranslateDetailSurahRouteArgs>(name);
}

class JuzTranslateDetailSurahRouteArgs {
  const JuzTranslateDetailSurahRouteArgs({
    this.key,
    required this.surahListEntity,
  });

  final Key? key;

  final List<JuzItemSurahEntity> surahListEntity;

  @override
  String toString() {
    return 'JuzTranslateDetailSurahRouteArgs{key: $key, surahListEntity: $surahListEntity}';
  }
}

/// generated route for
/// [MainScaffoldPage]
class Main extends PageRouteInfo<void> {
  const Main({List<PageRouteInfo>? children})
      : super(
          Main.name,
          initialChildren: children,
        );

  static const String name = 'Main';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [PageArabicPage]
class RouteArabicRoute extends PageRouteInfo<void> {
  const RouteArabicRoute({List<PageRouteInfo>? children})
      : super(
          RouteArabicRoute.name,
          initialChildren: children,
        );

  static const String name = 'RouteArabicRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [PageTranslationPage]
class RouteTranslationRoute extends PageRouteInfo<void> {
  const RouteTranslationRoute({List<PageRouteInfo>? children})
      : super(
          RouteTranslationRoute.name,
          initialChildren: children,
        );

  static const String name = 'RouteTranslationRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SajdaDetailPage]
class SajdaDetailRoute extends PageRouteInfo<SajdaDetailRouteArgs> {
  SajdaDetailRoute({
    Key? key,
    required AyatSajdaEntity ayatSajdaEntity,
    List<PageRouteInfo>? children,
  }) : super(
          SajdaDetailRoute.name,
          args: SajdaDetailRouteArgs(
            key: key,
            ayatSajdaEntity: ayatSajdaEntity,
          ),
          initialChildren: children,
        );

  static const String name = 'SajdaDetailRoute';

  static const PageInfo<SajdaDetailRouteArgs> page =
      PageInfo<SajdaDetailRouteArgs>(name);
}

class SajdaDetailRouteArgs {
  const SajdaDetailRouteArgs({
    this.key,
    required this.ayatSajdaEntity,
  });

  final Key? key;

  final AyatSajdaEntity ayatSajdaEntity;

  @override
  String toString() {
    return 'SajdaDetailRouteArgs{key: $key, ayatSajdaEntity: $ayatSajdaEntity}';
  }
}

/// generated route for
/// [SajdaPage]
class SajdaRoute extends PageRouteInfo<void> {
  const SajdaRoute({List<PageRouteInfo>? children})
      : super(
          SajdaRoute.name,
          initialChildren: children,
        );

  static const String name = 'SajdaRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SearchTextEnglishDetailPage]
class SearchTextEnglishDetailRoute
    extends PageRouteInfo<SearchTextEnglishDetailRouteArgs> {
  SearchTextEnglishDetailRoute({
    Key? key,
    required SearchEntity searchEntity,
    List<PageRouteInfo>? children,
  }) : super(
          SearchTextEnglishDetailRoute.name,
          args: SearchTextEnglishDetailRouteArgs(
            key: key,
            searchEntity: searchEntity,
          ),
          initialChildren: children,
        );

  static const String name = 'SearchTextEnglishDetailRoute';

  static const PageInfo<SearchTextEnglishDetailRouteArgs> page =
      PageInfo<SearchTextEnglishDetailRouteArgs>(name);
}

class SearchTextEnglishDetailRouteArgs {
  const SearchTextEnglishDetailRouteArgs({
    this.key,
    required this.searchEntity,
  });

  final Key? key;

  final SearchEntity searchEntity;

  @override
  String toString() {
    return 'SearchTextEnglishDetailRouteArgs{key: $key, searchEntity: $searchEntity}';
  }
}

/// generated route for
/// [SearchTextEnglishPage]
class SearchTextEnglishRoute extends PageRouteInfo<void> {
  const SearchTextEnglishRoute({List<PageRouteInfo>? children})
      : super(
          SearchTextEnglishRoute.name,
          initialChildren: children,
        );

  static const String name = 'SearchTextEnglishRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SurahAudioDetailPage]
class SurahAudioDetailRoute extends PageRouteInfo<SurahAudioDetailRouteArgs> {
  SurahAudioDetailRoute({
    Key? key,
    required int surahNumber,
    List<PageRouteInfo>? children,
  }) : super(
          SurahAudioDetailRoute.name,
          args: SurahAudioDetailRouteArgs(
            key: key,
            surahNumber: surahNumber,
          ),
          initialChildren: children,
        );

  static const String name = 'SurahAudioDetailRoute';

  static const PageInfo<SurahAudioDetailRouteArgs> page =
      PageInfo<SurahAudioDetailRouteArgs>(name);
}

class SurahAudioDetailRouteArgs {
  const SurahAudioDetailRouteArgs({
    this.key,
    required this.surahNumber,
  });

  final Key? key;

  final int surahNumber;

  @override
  String toString() {
    return 'SurahAudioDetailRouteArgs{key: $key, surahNumber: $surahNumber}';
  }
}

/// generated route for
/// [SurahDetailScreen]
class SurahDetailRoute extends PageRouteInfo<SurahDetailRouteArgs> {
  SurahDetailRoute({
    Key? key,
    required int surahNumber,
    List<PageRouteInfo>? children,
  }) : super(
          SurahDetailRoute.name,
          args: SurahDetailRouteArgs(
            key: key,
            surahNumber: surahNumber,
          ),
          initialChildren: children,
        );

  static const String name = 'SurahDetailRoute';

  static const PageInfo<SurahDetailRouteArgs> page =
      PageInfo<SurahDetailRouteArgs>(name);
}

class SurahDetailRouteArgs {
  const SurahDetailRouteArgs({
    this.key,
    required this.surahNumber,
  });

  final Key? key;

  final int surahNumber;

  @override
  String toString() {
    return 'SurahDetailRouteArgs{key: $key, surahNumber: $surahNumber}';
  }
}

/// generated route for
/// [SurahItemListPage]
class SurahItemListRoute extends PageRouteInfo<SurahItemListRouteArgs> {
  SurahItemListRoute({
    Key? key,
    required List<JuzItemSurahEntity> surahList,
    List<PageRouteInfo>? children,
  }) : super(
          SurahItemListRoute.name,
          args: SurahItemListRouteArgs(
            key: key,
            surahList: surahList,
          ),
          initialChildren: children,
        );

  static const String name = 'SurahItemListRoute';

  static const PageInfo<SurahItemListRouteArgs> page =
      PageInfo<SurahItemListRouteArgs>(name);
}

class SurahItemListRouteArgs {
  const SurahItemListRouteArgs({
    this.key,
    required this.surahList,
  });

  final Key? key;

  final List<JuzItemSurahEntity> surahList;

  @override
  String toString() {
    return 'SurahItemListRouteArgs{key: $key, surahList: $surahList}';
  }
}
