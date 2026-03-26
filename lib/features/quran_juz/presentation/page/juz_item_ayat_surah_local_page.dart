import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_surah_model.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/delete_juz_item_ayat_surah_local_provider.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/get_all_juz_item_ayat_surah_local_provider.dart';

@RoutePage()
class JuzItemAyatSurahLocalPage extends ConsumerStatefulWidget {
  const JuzItemAyatSurahLocalPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _JuzItemAyatSurahLocalPageState();
}

class _JuzItemAyatSurahLocalPageState
    extends ConsumerState<JuzItemAyatSurahLocalPage> {
  // create init function
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      // initite get db list
      ref
          .read(getAllJuzItemAyatSurahLocalProviderProvider.notifier)
          .getListItemAyatSurah();
    });
  }

  @override
  Widget build(BuildContext context) {
    // watch get all juz item ayat surah provider
    final juzItemAyatSurahProvider =
        ref.watch(getAllJuzItemAyatSurahLocalProviderProvider);

    // state for track loading dialog
    late bool _isLoading = false;

    // listen to delete juz item ayat surah local provider
    ref.listen<AsyncValue<String?>>(
      deleteJuzItemAyatSurahLocalProviderProvider,
      (prev, next) {
        // check for previous state
        if (prev == null) return;

        next.when(
          data: (data) {
            if (_isLoading && Navigator.canPop(context)) {
              Navigator.of(context, rootNavigator: true).pop();
              _isLoading = false;
            }

            if (data != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(data)),
              );
            }
          },
          error: (e, s) {
            if (_isLoading && Navigator.canPop(context)) {
              Navigator.of(context, rootNavigator: true).pop();
              _isLoading = false;
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(e.toString())),
            );
          },
          loading: () {
            if (!_isLoading) {
              // loading dialog is not showned yet, set dialog to true
              _isLoading = true;

              // show loading dialog
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
          },
        );
      },
    );

    return SafeArea(
      child: juzItemAyatSurahProvider.when(data: (data) {
        if (data.isNotEmpty) {
          // show data
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Surah Bookmark's",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    JuzItemAyatSurahModel getItem = data[index];

                    return Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      margin: EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.4),
                            offset: Offset(1, 2),
                            blurRadius: 8,
                          ),
                        ],
                        borderRadius: BorderRadius.all(
                          Radius.circular(8),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Text(
                                        getItem.surahText,
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1.1,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: IconButton(
                                        onPressed: () {
                                          // delete item
                                          ref
                                              .read(
                                                  deleteJuzItemAyatSurahLocalProviderProvider
                                                      .notifier)
                                              .deleteJuzItemAyatSurah(
                                                  getItem.surahText);
                                        },
                                        icon: Icon(
                                          Icons.delete_forever,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 12,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.language_outlined,
                                      size: 18,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    SizedBox(
                                      width: 6,
                                    ),
                                    Text(
                                      "Surah English Name",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1.1,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                getItem.surahEnglishName,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.translate_outlined,
                                      size: 18,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      "Surah Translation",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1.1,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Text(
                                getItem.surahEnglishTranslation,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      size: 18,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      "Surah Revelation",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1.1,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Text(
                                getItem.surahRevelationType,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.confirmation_number_sharp,
                                      size: 18,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      "Surah Number",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1.1,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                getItem.surahNumber.toString(),
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.format_list_numbered,
                                      size: 18,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      "Surah Ayat Number",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1.1,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                getItem.surahAyatNumber.toString(),
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  },
                ),
              )
            ],
          );
        } else {
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: Text("No Data..."),
                ),
              )
            ],
          );
        }
      }, error: (err, stackTrace) {
        return Column(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  "Error Happen : ${err.toString()}, ${stackTrace.toString()}",
                ),
              ),
            )
          ],
        );
      }, loading: () {
        return Column(
          children: [
            Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          ],
        );
      }),
    );
  }
}
