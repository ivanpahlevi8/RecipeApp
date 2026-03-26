import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class DetailScaffoldScreen extends StatefulWidget {
  const DetailScaffoldScreen({super.key});

  @override
  State<DetailScaffoldScreen> createState() => _DetailScaffoldScreenState();
}

class _DetailScaffoldScreenState extends State<DetailScaffoldScreen> {
  @override
  Widget build(BuildContext context) {
    return AutoRouter();
  }
}
