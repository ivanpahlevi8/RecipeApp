import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quran_project/core/router/app_router.dart';
import 'package:quran_project/features/Search/domain/entities/search_entity.dart';

class SearchTextEnglishItemWidget extends StatelessWidget {
  final SearchEntity searchEntity;
  const SearchTextEnglishItemWidget({
    super.key,
    required this.searchEntity,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // navigate to detail page
        AutoRouter.of(context).root.push(
              SearchTextEnglishDetailRoute(
                searchEntity: searchEntity,
              ),
            );
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        padding: EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 14,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.8),
              offset: Offset(4, 8),
              blurRadius: 8,
            )
          ],
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Ayat Number",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                Text(
                  searchEntity.number.toString(),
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
            Text(
              "English Translate.",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 6,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      searchEntity.englishText,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.justify,
                      maxLines: 4,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
