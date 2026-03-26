import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:page_flip/page_flip.dart';
import 'package:quran_project/features/quran_page_arabic/presentation/controller/page_arabic_remote_provider.dart';
import 'package:quran_project/features/quran_page_arabic/presentation/widget/page_arabic_ayat_item.dart';

@RoutePage()
class PageArabicPage extends ConsumerStatefulWidget {
  const PageArabicPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PageArabicPageState();
}

class _PageArabicPageState extends ConsumerState<PageArabicPage> {
  final _controller = GlobalKey<PageFlipWidgetState>();
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      // init page data
      ref.read(pageArabicRemoteProviderProvider.notifier).initQuranPage();
    });
  }

  @override
  Widget build(BuildContext context) {
    // watch provider
    final quranArabic = ref.watch(pageArabicRemoteProviderProvider);

    return SafeArea(
      child: quranArabic.when(
        data: (data) {
          // check for data size
          if (data.isEmpty) {
            // show loading
            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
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
                  return PageArabicAyatItem(
                    ayatList: data.pageAyats,
                  );
                },
              ).toList(),
              onPageFlipped: (pageIndex) async {
                if (pageIndex == data.length - 1) {
                  // update current page tracker
                  _currentPageIndex = pageIndex;

                  // request for next page
                  ref
                      .read(pageArabicRemoteProviderProvider.notifier)
                      .getSinglePage(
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
                    "Error happen : ${error.toString()}, ${stackTrace.toString()}",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              )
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
              )
            ],
          );
        },
      ),
    );
  }
}
