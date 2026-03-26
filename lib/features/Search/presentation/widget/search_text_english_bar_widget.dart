import 'package:flutter/material.dart';

class SearchTextEnglishBarWidget extends StatelessWidget {
  final Function(String) onSearchFunction;
  const SearchTextEnglishBarWidget({
    super.key,
    required this.onSearchFunction,
  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4,
        horizontal: 12,
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          prefixIcon: Icon(Icons.search),
          hintText: 'Search Surah English...',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 1, color: Colors.grey),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        ),
        onSubmitted: (text) {
          onSearchFunction(
            text,
          );
        },
      ),
    );
  }
}
