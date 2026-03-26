import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/delete_juz_item_ayat_local_provider.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/get_all_juz_item_ayat_local_provider.dart';
import 'package:quran_project/features/quran_juz/presentation/page/juz_ayat_item_list_local_page.dart';

@RoutePage()
class JuzAyatListLocalPage extends ConsumerStatefulWidget {
  const JuzAyatListLocalPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _JuzAyatListLocalPageState();
}

class _JuzAyatListLocalPageState extends ConsumerState<JuzAyatListLocalPage> {
  // ovveride init state
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      // init data for ayat list local from db
      ref
          .read(getAllJuzItemAyatLocalProviderProvider.notifier)
          .getJuzItemAyatList();
    });
  }

  void _showDeleteDialog(BuildContext context, JuzItemAyatModel item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Warning!!!"),
        content: Text("Are you sure want to delete ${item.ayatText}?"),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text('Yes'),
            onPressed: () {
              Navigator.pop(context); // Close dialog

              // Perform delete
              ref
                  .read(deleteJuzItemAyatLocalProviderProvider.notifier)
                  .deleteJuzItemAyat(item.ayatText);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // create state to check weather loading already shown or not
    late bool _showLoadingDialog = false;

    ref.listen<AsyncValue<String?>>(
      deleteJuzItemAyatLocalProviderProvider,
      (prev, next) {
        // check for previous state
        if (prev == null) {
          return;
        }

        // check for next
        next.when(
          data: (data) {
            if (_showLoadingDialog && Navigator.canPop(context)) {
              Navigator.of(context, rootNavigator: true).pop();
              _showLoadingDialog = false;
            }

            if (data != null) {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text(
                      "Warning!!!",
                    ),
                    content: const Text(
                      "Success deleting item from records...",
                    ),
                    actions: [
                      TextButton(
                        style: TextButton.styleFrom(
                            textStyle: Theme.of(context).textTheme.labelLarge),
                        child: const Text('Ok'),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  );
                },
              );
            }
          },
          error: (error, stackTrace) {
            if (_showLoadingDialog && Navigator.canPop(context)) {
              Navigator.of(context, rootNavigator: true).pop();
              _showLoadingDialog = false;
            }

            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: const Text(
                    "Warning!!!",
                  ),
                  content: Text(
                    "Error when deleting record : ${error.toString()}, ${stackTrace.toString()}",
                  ),
                  actions: [
                    TextButton(
                      style: TextButton.styleFrom(
                          textStyle: Theme.of(context).textTheme.labelLarge),
                      child: const Text('Ok'),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                );
              },
            );
          },
          loading: () {
            if (_showLoadingDialog && Navigator.canPop(context)) {
              Navigator.of(context, rootNavigator: true).pop();
              _showLoadingDialog = false;
            }

            // show loading dialog
            if (!_showLoadingDialog) {
              _showLoadingDialog = true;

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

    // create provider for get all juz item ayat local
    var juzItemAyatLocalProvider =
        ref.watch(getAllJuzItemAyatLocalProviderProvider);

    return SafeArea(
      child: juzItemAyatLocalProvider.when(data: (data) {
        // check if data exist or not
        if (data == null) {
          // show loading page
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              )
            ],
          );
        }

        // return data page
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Ayat Bookmark's",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  // get single data
                  JuzItemAyatModel getItem = data[index];

                  // show data
                  return JuzAyatItemListLocalPage(
                    getItem: getItem,
                    onDeleteItem: (deletedItem) {
                      setState(() {
                        // show delete dialog
                        _showDeleteDialog(context, getItem);
                      });
                    },
                  );
                },
              ),
            ),
          ],
        );
      }, error: (e, s) {
        return Column(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  "Error Happen : ${e.toString()}, ${s.toString()}",
                  style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).colorScheme.error,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.1),
                  textAlign: TextAlign.justify,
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
