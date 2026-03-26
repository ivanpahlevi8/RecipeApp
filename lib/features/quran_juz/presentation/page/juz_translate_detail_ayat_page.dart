import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_entitiy.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_surah_ayat_data_entity.dart';

@RoutePage()
class JuzTranslateDetailAyatPage extends StatefulWidget {
  final List<JuzItemAyatEntitiy> itemAyatEntity;
  const JuzTranslateDetailAyatPage({super.key, required this.itemAyatEntity});

  @override
  State<JuzTranslateDetailAyatPage> createState() =>
      _JuzTranslateDetailAyatPageState();
}

class _JuzTranslateDetailAyatPageState
    extends State<JuzTranslateDetailAyatPage> {
  @override
  Widget build(BuildContext context) {
    // populated data to show based on surah

    // create surah counter
    int surahCounter = -1;

    // create surah name to tracked surah name changed
    String surahName = "";

    // create list of data
    List<JuzItemSurahAyatDataEntity> dataPopulated = [];

    // loop through all data
    for (var ayatItem in widget.itemAyatEntity) {
      // check for surah name, is it already on other surah or not
      if (surahName != ayatItem.ayatSurah.surahEnglishName) {
        // change surah, increment surah counter
        surahCounter += 1;

        // update surah name
        surahName = ayatItem.ayatSurah.surahEnglishName;

        // create item surah ayat data entity
        JuzItemSurahAyatDataEntity juzItemSurahAyatDataEntity =
            JuzItemSurahAyatDataEntity(
          surahEntity: ayatItem.ayatSurah,
          ayatEntity: [ayatItem],
        );

        // add item surah ayat data entity into populated data list
        dataPopulated.add(
          juzItemSurahAyatDataEntity,
        );
      } else {
        // surah name not changging, still on same surah but diffrent ayat
        // access juz item surah ayat using surah counter to insert new ayat
        dataPopulated[surahCounter].ayatEntity.add(
              ayatItem,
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
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: dataPopulated.length,
                itemBuilder: (context, index) {
                  // get single item
                  JuzItemSurahAyatDataEntity itemData = dataPopulated[index];

                  // show item view
                  return Container(
                    margin: EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          8.0,
                        ),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color:
                                Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.all(
                              Radius.circular(
                                8.0,
                              ),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                itemData.surahEntity.surahEnglishName,
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.1,
                                    fontSize: 22,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface),
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Surah Number",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                  Text(
                                    itemData.surahEntity.surahNumber.toString(),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Surah Arabic",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                  Text(
                                    itemData.surahEntity.surahText,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Surah Translation",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                  Text(
                                    itemData
                                        .surahEntity.surahEnglishTranslation,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Surah Relevation",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                  Text(
                                    itemData.surahEntity.surahRevelationType,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Surah Ayats Number",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                  Text(
                                    itemData.surahEntity.surahAyatNumber
                                        .toString(),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        ...itemData.ayatEntity.map((ayatItem) {
                          return Container(
                            margin: EdgeInsets.symmetric(
                              vertical: 8.0,
                              horizontal: 12.0,
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(
                                  6.0,
                                ),
                              ),
                              border: Border.all(
                                color: Colors.black54,
                                width: 1.0,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 6.0,
                                  offset: Offset(1, 2),
                                ),
                              ],
                              color: Theme.of(context)
                                  .colorScheme
                                  .secondaryContainer,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    ayatItem.ayatText,
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.all(
                                    8,
                                  ),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        offset: Offset(2, 2),
                                        blurStyle: BlurStyle.outer,
                                      ),
                                    ],
                                    border: Border.all(
                                      color: Colors.black38,
                                      width: 1.2,
                                    ),
                                  ),
                                  child: Text(
                                    ayatItem.ayatNumber.toString(),
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.1,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        })
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
