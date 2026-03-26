import 'package:flutter/material.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_entity.dart';
import 'package:quran_project/features/Sajadah/presentation/widget/sajda_item_list_widget.dart';

class SajdaScreen extends StatelessWidget {
  final List<AyatSajdaEntity> data;
  final Function(AyatSajdaEntity) onDetail;
  const SajdaScreen({
    super.key,
    required this.data,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Ayat Sajda List",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SajdaItemListWidget(
          ayatSajdaData: data,
          onDetail: onDetail,
        )
      ],
    );
  }
}
