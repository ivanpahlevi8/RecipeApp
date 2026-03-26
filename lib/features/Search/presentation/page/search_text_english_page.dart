import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_project/features/Search/presentation/controller/search_text_english_provider.dart';
import 'package:quran_project/features/Search/presentation/widget/search_text_english_bar_widget.dart';
import 'package:quran_project/features/Search/presentation/widget/search_text_english_item_widget.dart';

@RoutePage()
class SearchTextEnglishPage extends ConsumerStatefulWidget {
  const SearchTextEnglishPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SearchTextEnglishPageState();
}

class _SearchTextEnglishPageState extends ConsumerState<SearchTextEnglishPage> {
  @override
  Widget build(BuildContext context) {
    // listen to search text
    final searchTextEnglish = ref.watch(searchTextEnglishProvider);

    return Stack(children: [
      Container(
        decoration: BoxDecoration(
          color: Colors.black26,
        ),
      ),
      SafeArea(
          child: Column(children: [
        Expanded(
            child: Column(
          children: [
            SearchTextEnglishBarWidget(
              onSearchFunction: (text) {
                ref
                    .read(searchTextEnglishProvider.notifier)
                    .searchDataText(text: text);
              },
            ),
            searchTextEnglish.when(
              data: (data) {
                // check for data nullability
                if (data != null) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: data.searchEntity.length,
                      itemBuilder: (context, index) {
                        // get data
                        final getData = data.searchEntity[index];

                        // return items
                        return SearchTextEnglishItemWidget(
                          searchEntity: getData,
                        );
                      },
                    ),
                  );
                } else {
                  return SizedBox();
                }
              },
              error: (error, stackTrace) {
                return Expanded(
                  child: Center(
                    child: Text(
                      "Error : ${error.toString()}, ${stackTrace.toString()}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                );
              },
              loading: () {
                return Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              },
            ),
          ],
        ))
      ]))
    ]);
  }
}
