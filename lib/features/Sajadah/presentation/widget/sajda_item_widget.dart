import 'package:flutter/material.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_entity.dart';

class SajdaItemWidget extends StatelessWidget {
  final Function(AyatSajdaEntity) onDetailSajda;
  final AyatSajdaEntity ayatSajdaEntity;
  const SajdaItemWidget({
    super.key,
    required this.onDetailSajda,
    required this.ayatSajdaEntity,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onDetailSajda(ayatSajdaEntity);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        margin: EdgeInsets.symmetric(
          vertical: 4,
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              offset: Offset(4, 8),
              blurRadius: 10,
            ),
          ],
          color: Colors.white,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Number In Surah",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
                Text(
                  ayatSajdaEntity.numberInSurah.toString(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Ayat Translate",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 6,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                ayatSajdaEntity.text,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.justify,
                softWrap: true,
              ),
            )
          ],
        ),
      ),
    );
  }
}
