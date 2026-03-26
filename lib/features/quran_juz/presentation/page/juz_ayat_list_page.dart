import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_entitiy.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_surah_ayat_data_entity.dart';
import 'package:quran_project/features/quran_juz/presentation/controller/insert_juz_item_ayat_local_provider.dart';

@RoutePage()
class JuzAyatListPage extends ConsumerStatefulWidget {
  // create surah list input
  final List<JuzItemAyatEntitiy> ayatList;

  const JuzAyatListPage({
    super.key,
    required this.ayatList,
  });

  @override
  ConsumerState<JuzAyatListPage> createState() => _JuzAyatListPageState();
}

class _JuzAyatListPageState extends ConsumerState<JuzAyatListPage> {
  @override
  Widget build(BuildContext context) {
    // create state for show the dialog
    late bool isShowDialog = false;

    // watch for insert juz item ayat
    ref.listen<AsyncValue<String?>>(insertJuzItemAyatLocalProviderProvider,
        (prev, next) {
      if (prev == null) {
        return;
      }

      next.when(
        data: (data) {
          if (isShowDialog && Navigator.canPop(context)) {
            // if dialog already shown, unshow the dialog
            Navigator.of(context, rootNavigator: true).pop();
            isShowDialog = false;
          }

          // check if data null or not
          if (data != null) {
            // show success message
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(
              "Success to Insert Data...",
            )));
          }
        },
        error: (e, s) {
          // check if dialog already shown
          if (isShowDialog && Navigator.canPop(context)) {
            // if dialog already shown, unshow the dialog
            Navigator.of(context, rootNavigator: true).pop();
            isShowDialog = false;
          }

          // show error message on snackbar
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
              "Error Happen : ${e.toString()}, ${s.toString()}",
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ));
        },
        loading: () {
          // unshow dialog first if its alread appear
          if (isShowDialog && Navigator.canPop(context)) {
            // if dialog already shown, unshow the dialog
            Navigator.of(context, rootNavigator: true).pop();
            isShowDialog = false;
          }

          // show loading
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(
              child: CircularProgressIndicator(),
            ),
          );

          // set show dialog to tru
          isShowDialog = true;
        },
      );
    });

    // create state to hold surah name
    String surahName = "";

    // create state to hold surah counter
    int surahCounter = -1;

    // create data to be populated
    List<JuzItemSurahAyatDataEntity> dataPopulated = [];

    // loop through all data
    for (int i = 0; i < widget.ayatList.length; i++) {
      // get data
      JuzItemAyatEntitiy getData = widget.ayatList[i];

      // check if the surah name same or not
      if (surahName != getData.ayatSurah.surahEnglishName) {
        // increment surah counter as it met new surah
        surahCounter = surahCounter + 1;

        // entered new surah, create object and insert it into list
        JuzItemSurahAyatDataEntity surahItem = JuzItemSurahAyatDataEntity(
          surahEntity: getData.ayatSurah,
          ayatEntity: [getData],
        );

        // inser surah item into list
        dataPopulated.add(surahItem);

        // update surah name
        surahName = getData.ayatSurah.surahEnglishName;
      } else {
        // insert new ayat using surah counter
        dataPopulated[surahCounter].ayatEntity.add(
              getData,
            );
      }
    }
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            "Ayat List",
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
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: dataPopulated.length,
                  itemBuilder: (context, index) {
                    // get item data
                    final JuzItemSurahAyatDataEntity getAyatItem =
                        dataPopulated[index];

                    return Container(
                      margin: EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.symmetric(
                          vertical: BorderSide(
                            color: Theme.of(context).colorScheme.onSurface,
                            width: 1.4,
                            style: BorderStyle.solid,
                          ),
                        ),
                        borderRadius: BorderRadius.all(
                          Radius.circular(6),
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(6),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(4, 8),
                                  color: Colors.black12,
                                  blurRadius: 6,
                                ),
                              ],
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            child: IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    getAyatItem.surahEntity.surahEnglishName,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1.2,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 6,
                                  ),
                                  VerticalDivider(
                                    width: 1,
                                    thickness: 2,
                                    color:
                                        Theme.of(context).colorScheme.onSurface,
                                  ),
                                  SizedBox(
                                    width: 6,
                                  ),
                                  Text(
                                    getAyatItem.surahEntity.surahText,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1.2,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 6,
                          ),
                          ...getAyatItem.ayatEntity.map((data) {
                            return Container(
                              margin: EdgeInsets.symmetric(
                                vertical: 6,
                                horizontal: 12,
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 6,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8),
                                ),
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer,
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(4, 8),
                                    color: Colors.black26,
                                    blurRadius: 8,
                                  )
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(
                                          8,
                                        ),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondaryContainer,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black12,
                                              offset: Offset(2, 2),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                        child: Text(
                                          data.ayatNumber.toString(),
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: 1.1,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          ref
                                              .read(
                                                  insertJuzItemAyatLocalProviderProvider
                                                      .notifier)
                                              .insertItemAyat(JuzItemAyatModel(
                                                ayatNumber: data.ayatNumber,
                                                ayatText: data.ayatText,
                                                ayatSurah: data.ayatSurah,
                                                ayatNumberInSurah:
                                                    data.ayatNumberInSurah,
                                                ayatJuzNumber:
                                                    data.ayatJuzNumber,
                                                ayatManzilNumber:
                                                    data.ayatManzilNumber,
                                                ayatPageNumber:
                                                    data.ayatPageNumber,
                                                ayatRukuNumber:
                                                    data.ayatRukuNumber,
                                                ayatHizbQuarter:
                                                    data.ayatHizbQuarter,
                                                ayatSajda: data.ayatSajda,
                                              ));
                                        },
                                        icon: Icon(
                                          Icons.bookmark,
                                          size: 18,
                                          color: Colors.black,
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 6,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          data.ayatText,
                                          style: TextStyle(
                                            fontSize: 24,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .surface,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 1.1,
                                          ),
                                          textAlign: TextAlign.end,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ));
  }
}
