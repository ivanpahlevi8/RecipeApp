import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quran_project/core/router/app_router.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_entity.dart';
import 'package:quran_project/features/quran_juz/presentation/widget/juz_item_card.dart';

@RoutePage()
class JuzItemTranslatePage extends StatelessWidget {
  const JuzItemTranslatePage({super.key});

  @override
  Widget build(BuildContext context) {
    // create juz item data
    final List<JuzItemEntity> juzData = [
      JuzItemEntity(juzName: "Juz 1", juzValue: 1),
      JuzItemEntity(juzName: "Juz 2", juzValue: 2),
      JuzItemEntity(juzName: "Juz 3", juzValue: 3),
      JuzItemEntity(juzName: "Juz 4", juzValue: 4),
      JuzItemEntity(juzName: "Juz 5", juzValue: 5),
      JuzItemEntity(juzName: "Juz 6", juzValue: 6),
      JuzItemEntity(juzName: "Juz 7", juzValue: 7),
      JuzItemEntity(juzName: "Juz 8", juzValue: 8),
      JuzItemEntity(juzName: "Juz 9", juzValue: 9),
      JuzItemEntity(juzName: "Juz 10", juzValue: 10),
      JuzItemEntity(juzName: "Juz 11", juzValue: 11),
      JuzItemEntity(juzName: "Juz 12", juzValue: 12),
      JuzItemEntity(juzName: "Juz 13", juzValue: 13),
      JuzItemEntity(juzName: "Juz 14", juzValue: 14),
      JuzItemEntity(juzName: "Juz 15", juzValue: 15),
      JuzItemEntity(juzName: "Juz 16", juzValue: 16),
      JuzItemEntity(juzName: "Juz 17", juzValue: 17),
      JuzItemEntity(juzName: "Juz 18", juzValue: 18),
      JuzItemEntity(juzName: "Juz 19", juzValue: 19),
      JuzItemEntity(juzName: "Juz 20", juzValue: 20),
      JuzItemEntity(juzName: "Juz 21", juzValue: 21),
      JuzItemEntity(juzName: "Juz 22", juzValue: 22),
      JuzItemEntity(juzName: "Juz 23", juzValue: 23),
      JuzItemEntity(juzName: "Juz 24", juzValue: 24),
      JuzItemEntity(juzName: "Juz 25", juzValue: 25),
      JuzItemEntity(juzName: "Juz 26", juzValue: 26),
      JuzItemEntity(juzName: "Juz 27", juzValue: 27),
      JuzItemEntity(juzName: "Juz 28", juzValue: 28),
      JuzItemEntity(juzName: "Juz 29", juzValue: 29),
      JuzItemEntity(juzName: "Juz 30", juzValue: 30),
    ];

    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Quran Juz Translation",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.1,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: juzData.length,
              itemBuilder: (context, index) {
                // get data
                JuzItemEntity getData = juzData[index];

                // show item view
                return JuzItemCard(
                  textName: getData.juzName,
                  textValue: getData.juzValue,
                  onJuzDetail: () {
                    // on detail click
                    AutoRouter.of(context).root.push(
                          JuzTranslateDetailRoute(
                            juzNumber: getData.juzValue,
                          ),
                        );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
