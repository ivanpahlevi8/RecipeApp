import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quran_project/core/router/app_router.dart';

@RoutePage(name: "Main")
class MainScaffoldPage extends StatefulWidget {
  const MainScaffoldPage({super.key});

  @override
  State<MainScaffoldPage> createState() => _MainScaffoldPageState();
}

class _MainScaffoldPageState extends State<MainScaffoldPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Quran App"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text("Menu"),
            ),
            ListTile(
              title: Text(
                "Home",
              ),
              onTap: () {
                context.pushRoute(const Home());
              },
            ),
            ListTile(
              title: Text("Surah List"),
              onTap: () {
                context.pushRoute(
                  const AllSurahAudioRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Search Text English"),
              onTap: () {
                context.pushRoute(
                  const SearchTextEnglishRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Ayat Sajda List"),
              onTap: () {
                context.pushRoute(
                  const SajdaRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Quran Page Translation"),
              onTap: () {
                context.pushRoute(
                  const RouteTranslationRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Quran Page Arabic"),
              onTap: () {
                context.pushRoute(
                  const RouteArabicRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Quran Juz"),
              onTap: () {
                context.pushRoute(
                  const JuzItemRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Quran Juz Translate"),
              onTap: () {
                context.pushRoute(
                  const JuzItemTranslateRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Ayat Surah Local Saved"),
              onTap: () {
                context.pushRoute(
                  const JuzItemAyatSurahLocalRoute(),
                );
              },
            ),
            ListTile(
              title: Text("Ayat List Local Saved"),
              onTap: () {
                context.pushRoute(
                  const JuzAyatListLocalRoute(),
                );
              },
            )
          ],
        ),
      ),
      body: const AutoRouter(),
    );
  }
}
