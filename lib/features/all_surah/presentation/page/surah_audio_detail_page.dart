import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_ayat_audio_entity.dart';
import 'package:quran_project/features/all_surah/presentation/controller/surah_audio_detail_provider.dart';
import 'package:quran_project/features/all_surah/presentation/widget/audio_surah_item_widget.dart';
import 'package:quran_project/features/all_surah/presentation/widget/surah_detail_info_card.dart';

@RoutePage()
class SurahAudioDetailPage extends ConsumerStatefulWidget {
  final int surahNumber;
  const SurahAudioDetailPage({super.key, required this.surahNumber});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SurahAudioDetailPageState();
}

class _SurahAudioDetailPageState extends ConsumerState<SurahAudioDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(surahAudioDetailProvider.notifier)
          .getSurahDetail(surahNumber: widget.surahNumber);
    });
  }

  @override
  Widget build(BuildContext context) {
    // watch provdier
    var surahAudioDetail = ref.watch(surahAudioDetailProvider);

    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            "Detail Surah",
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
        body: Stack(children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.black26,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                surahAudioDetail.when(data: (data) {
                  if (data == null) {
                    return Expanded(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  } else {
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 14,
                        ),
                        child: Column(
                          children: [
                            SurahDetailInfoCard(
                              surahNumber: data.surahNumber,
                              surahNameArab: data.surahNameArab,
                              surahNameEnglish: data.surahNameEnglish,
                              surahNameEnglishTranslation:
                                  data.surahTranslation,
                              surahRelevationType: data.surahType,
                              surahNumberOfAyats: data.numberOFAyat.toString(),
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Text(
                              "Ayat References",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Expanded(
                              child: ListView.builder(
                                itemCount: data.ayatReferences.length,
                                itemBuilder: (context, index) {
                                  SurahAyatAudioEntity item =
                                      data.ayatReferences[index];

                                  return AudioSurahItemWidget(
                                      surahAyatAudioEntity: item);
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }
                }, error: (error, stackTrace) {
                  return Expanded(
                    child: Center(
                      child: Text(
                        "Error happen : ${error.toString()}, ${stackTrace.toString()}",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.redAccent,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }, loading: () {
                  return Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ],
                  );
                })
              ],
            ),
          )
        ]));
  }
}
