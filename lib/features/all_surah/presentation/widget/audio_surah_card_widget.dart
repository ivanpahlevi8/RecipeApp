import 'package:flutter/material.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_data_entity.dart';

class AudioSurahCardWidget extends StatelessWidget {
  final SurahDataEntity surahDataEntity;
  final Function onClick;

  const AudioSurahCardWidget(
      {super.key, required this.surahDataEntity, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onClick();
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 1.0),
          borderRadius: BorderRadius.all(Radius.circular(8)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8.0,
              offset: Offset(2, 4),
            ),
          ],
          color: Theme.of(context).colorScheme.primaryContainer,
        ),
        child: Row(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                  ),
                  child: Text(
                    surahDataEntity.surahNameArab,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(
                  surahDataEntity.surahNameEnglish,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
