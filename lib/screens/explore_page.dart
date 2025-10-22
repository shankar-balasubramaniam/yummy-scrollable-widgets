import 'package:flutter/material.dart';
import 'package:scrollable_widgets/api/mock_yummy_service.dart';

class ExplorePage extends StatelessWidget {
  final mockService = MockYummyService();

  ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Explore Page Setup", style: TextStyle(fontSize: 32)),
    );
  }
}
