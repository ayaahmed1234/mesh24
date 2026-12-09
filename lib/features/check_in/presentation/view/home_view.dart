import 'package:flutter/material.dart';

import '../sections/home_dashboard_section.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: HomeDashboardSection());
  }
}
