import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_project/core/router/app_router.dart';
import 'package:quran_project/features/all_surah/presentation/controller/all_surah_provider.dart';
import 'package:quran_project/features/all_surah/presentation/widget/audio_surah_card_widget.dart';

@RoutePage()
class AllSurahAudioPage extends ConsumerStatefulWidget {
  const AllSurahAudioPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AllSurahAudioPageState();
}

class _AllSurahAudioPageState extends ConsumerState<AllSurahAudioPage> {
  @override
  Widget build(BuildContext context) {
    // listen to all surah provider
    var allSurah = ref.watch(allSurahProvider);

    return Stack(children: [
      Container(
        decoration: BoxDecoration(
          color: Colors.black26,
        ),
      ),
      SafeArea(
        child: Column(
          children: [
            Expanded(
              child: allSurah.when(data: (data) {
                return ListView.builder(
                  itemCount: data.allSurahList.length,
                  itemBuilder: (context, index) {
                    // get data
                    var getData = data.allSurahList[index];

                    return AudioSurahCardWidget(
                      surahDataEntity: getData,
                      onClick: () {
                        AutoRouter.of(context).root.push(
                              SurahAudioDetailRoute(
                                surahNumber: getData.surahNumber,
                              ),
                            );
                      },
                    );
                  },
                );
              }, error: (error, stackTrace) {
                return Center(
                  child: Text(
                    "Error when accessing Quran Meta Data : $error",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                );
              }, loading: () {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }),
            )
          ],
        ),
      )
    ]);
  }
}
