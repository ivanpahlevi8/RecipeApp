import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_entity.dart';
import 'package:quran_project/features/Sajadah/presentation/widget/ayat_sajda_item_widget.dart';
import 'package:quran_project/features/Sajadah/presentation/widget/surah_sajda_item_widget.dart';

@RoutePage()
class SajdaDetailPage extends StatefulWidget {
  final AyatSajdaEntity ayatSajdaEntity;
  const SajdaDetailPage({
    super.key,
    required this.ayatSajdaEntity,
  });

  @override
  State<SajdaDetailPage> createState() => _SajdaDetailPageState();
}

class _SajdaDetailPageState extends State<SajdaDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Detail Page",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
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
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.black26,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Ayat Sajda Detail",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  SurahSajdaItemWidget(
                    surahSajdaEntity: widget.ayatSajdaEntity.surahSajdaEntity,
                    onDetailSurah: (surahSajdaItem) {},
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  AyatSajdaItemWidget(
                    numberInSurah: widget.ayatSajdaEntity.numberInSurah,
                    juz: widget.ayatSajdaEntity.juz,
                    manzil: widget.ayatSajdaEntity.manzil,
                    page: widget.ayatSajdaEntity.page,
                    ruku: widget.ayatSajdaEntity.ruku,
                    hizbQuarter: widget.ayatSajdaEntity.hizbQuarter,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
