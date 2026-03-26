import 'package:flutter/material.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_entity.dart';
import 'package:quran_project/features/Sajadah/presentation/widget/sajda_item_widget.dart';

class SajdaItemListWidget extends StatelessWidget {
  final List<AyatSajdaEntity> ayatSajdaData;
  final Function(AyatSajdaEntity) onDetail;
  const SajdaItemListWidget({
    super.key,
    required this.ayatSajdaData,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: ayatSajdaData.length,
        itemBuilder: (context, index) {
          // get data
          final getData = ayatSajdaData[index];

          // show item list
          return SajdaItemWidget(
            ayatSajdaEntity: getData,
            onDetailSajda: (sajdaEntity) {
              onDetail(sajdaEntity);
            },
          );
        },
      ),
    );
  }
}
