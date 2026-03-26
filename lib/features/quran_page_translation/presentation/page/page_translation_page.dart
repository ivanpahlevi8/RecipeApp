import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:page_flip/page_flip.dart';
import 'package:quran_project/features/quran_page_translation/presentation/controller/page_translation_provider.dart';
import 'package:quran_project/features/quran_page_translation/presentation/widget/page_translation_ayat_item.dart';

@RoutePage()
class PageTranslationPage extends ConsumerStatefulWidget {
  const PageTranslationPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PageTranslationPageState();
}

class _PageTranslationPageState extends ConsumerState<PageTranslationPage> {
  final _controller = GlobalKey<PageFlipWidgetState>();
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      // init page data
      ref.read(pageTranslationProvider.notifier).initPages();
    });
  }

  @override
  Widget build(BuildContext context) {
    // read provider
    final pageTranslation = ref.watch(pageTranslationProvider);

    return SafeArea(
      child: pageTranslation.when(
        data: (data) {
          if (data.isEmpty) {
            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              ],
            );
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (_controller.currentState != null) {
                _controller.currentState!.goToPage(_currentPageIndex);
              }
            });
            return PageFlipWidget(
              key: _controller,
              children: data.map(
                (data) {
                  return PageTranslationAyatItem(
                    ayatList: data.ayats,
                  );
                },
              ).toList(),
              onPageFlipped: (pageIndex) async {
                if (pageIndex == data.length - 1) {
                  // update current page tracker
                  _currentPageIndex = pageIndex;

                  // request for next page
                  ref.read(pageTranslationProvider.notifier).getPageTranslation(
                        pageNum: pageIndex + 1,
                      );
                }
              },
            );
          }
        },
        error: (error, stackTrace) {
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    "Error Happen : ${error.toString()}, ${stackTrace.toString()}",
                  ),
                ),
              ),
            ],
          );
        },
        loading: () {
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
