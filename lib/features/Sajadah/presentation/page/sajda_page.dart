import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_project/core/router/app_router.dart';
import 'package:quran_project/features/Sajadah/presentation/controller/ayats_sajda_provider.dart';
import 'package:quran_project/features/Sajadah/presentation/widget/sajda_screen.dart';

@RoutePage()
class SajdaPage extends ConsumerStatefulWidget {
  const SajdaPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SajdaPageState();
}

class _SajdaPageState extends ConsumerState<SajdaPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(ayatsSajdaProvider.notifier).getAyatsSajda();
    });
  }

  @override
  Widget build(BuildContext context) {
    // listen to provider
    final ayatSajdaState = ref.watch(ayatsSajdaProvider);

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
              child: ayatSajdaState.when(
                data: (data) {
                  // check for data
                  if (data.sajdaAyats.isEmpty) {
                    return Column(
                      children: [
                        Center(
                          child: CircularProgressIndicator(),
                        )
                      ],
                    );
                  } else {
                    return SajdaScreen(
                      data: data.sajdaAyats,
                      onDetail: (sajdaEntity) {
                        AutoRouter.of(context).root.push(
                              SajdaDetailRoute(
                                ayatSajdaEntity: sajdaEntity,
                              ),
                            );
                      },
                    );
                  }
                },
                error: (error, stackTrace) {
                  return Column(
                    children: [
                      Center(
                        child: Text(
                          "Error happen : ${error.toString()}, ${stackTrace.toString()}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.redAccent,
                          ),
                        ),
                      )
                    ],
                  );
                },
                loading: () {
                  return Column(
                    children: [
                      Center(
                        child: CircularProgressIndicator(),
                      )
                    ],
                  );
                },
              ),
            )
          ],
        ),
      )
    ]);
  }
}
