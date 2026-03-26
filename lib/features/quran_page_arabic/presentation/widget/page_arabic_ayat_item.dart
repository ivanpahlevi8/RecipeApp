import 'package:flutter/material.dart';
import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_ayat_entity.dart';

class PageArabicAyatItem extends StatelessWidget {
  final List<PageArabicAyatEntity> ayatList;
  const PageArabicAyatItem({
    super.key,
    required this.ayatList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 12,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            offset: Offset(4, 8),
            blurRadius: 8,
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            RichText(
              textAlign: TextAlign.justify,
              textDirection: TextDirection.rtl,
              text: TextSpan(
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    wordSpacing: 1.2,
                    letterSpacing: 1.5,
                  ),
                  children: [
                    for (int i = 0; i < ayatList.length; i++) ...[
                      TextSpan(
                        text: ayatList[i].ayatText,
                      ),
                      if (i < ayatList.length - 1)
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .secondaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  ayatList[i].ayatNumber.toString(),
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (i < ayatList.length - 1) const TextSpan(text: ' '),
                    ]
                  ]),
            )
          ],
        ),
      ),
    );
  }
}
