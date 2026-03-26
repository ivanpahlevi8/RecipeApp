import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_project/core/router/app_router.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/juz_item_translate_remote_provider.dart';

@RoutePage()
class JuzTranslateDetailPage extends ConsumerStatefulWidget {
  final int juzNumber;
  const JuzTranslateDetailPage({
    super.key,
    required this.juzNumber,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _JuzTranslateDetailPageState();
}

class _JuzTranslateDetailPageState
    extends ConsumerState<JuzTranslateDetailPage> {
  @override
  void initState() {
    super.initState();

    // init data for juz item translate remote
    Future.microtask(() {
      ref.read(juzItemTranslateRemoteProvider.notifier).initData(
            widget.juzNumber,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    // watch juz item translate remote provider
    final juzItemTranslateRiverpod = ref.watch(juzItemTranslateRemoteProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Juz ${widget.juzNumber} Information",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 28,
            color: Colors.white,
          ),
          onPressed: () => context.router.pop(),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: juzItemTranslateRiverpod.when(data: (data) {
                // check if data is not null, because at pre initi data is null
                if (data != null) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black38,
                              offset: Offset(4, 8),
                              blurRadius: 8,
                            )
                          ],
                          borderRadius: BorderRadius.all(
                            Radius.circular(8.0),
                          ),
                          shape: BoxShape.rectangle,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Juz Information",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1.1,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Juz Identifier",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                ),
                                Text(
                                  data.dataEdition.editionIdentifier,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Juz Identifier Name",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                ),
                                Text(
                                  data.dataEdition.editionName,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "English Name Version",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                ),
                                Text(
                                  data.dataEdition.editionEnglishName,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Ayat Format",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                ),
                                Text(
                                  data.dataEdition.editionFormat,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Edition Type",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                ),
                                Text(
                                  data.dataEdition.editionType,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Reading Direction",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                ),
                                Text(
                                  data.dataEdition.editionDirection,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1.1,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Container(
                        margin: EdgeInsetsDirectional.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(
                            Radius.circular(8),
                          ),
                          color: Theme.of(context).colorScheme.primaryContainer,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              offset: Offset(2, 4),
                              blurRadius: 8.0,
                            )
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Surah List Information",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1.1,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                // navigate to surah list
                                AutoRouter.of(context).root.push(
                                      JuzTranslateDetailSurahRoute(
                                        surahListEntity: data.dataSurahs,
                                      ),
                                    );
                              },
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Theme.of(context).colorScheme.onSurface,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Container(
                        margin: EdgeInsetsDirectional.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(
                            Radius.circular(8),
                          ),
                          color: Theme.of(context).colorScheme.primaryContainer,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              offset: Offset(2, 4),
                              blurRadius: 8.0,
                            )
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Ayat List Information",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1.1,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                // navigate to surah list
                                AutoRouter.of(context).root.push(
                                      JuzTranslateDetailAyatRoute(
                                        itemAyatEntity: data.dataAyats,
                                      ),
                                    );
                              },
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Theme.of(context).colorScheme.onSurface,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  );
                } else {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
              }, error: (error, stackTrace) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Error happen : ${error.toString()}, ${stackTrace.toString()}",
                    ),
                  ],
                );
              }, loading: () {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                  ],
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
