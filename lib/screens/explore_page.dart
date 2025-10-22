import 'package:flutter/material.dart';
import 'package:scrollable_widgets/api/mock_yummy_service.dart';
import 'package:scrollable_widgets/components/restaurant_section.dart';

class ExplorePage extends StatelessWidget {
  final mockService = MockYummyService();

  ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Add ListView Future Builder
    return FutureBuilder(
      future: mockService.getExploreData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          final restaurants = snapshot.data?.restaurants ?? [];
          final categories = snapshot.data?.categories ?? [];
          final posts = snapshot.data?.friendPosts ?? [];
          // TODO: Wrap in a ListView
          return RestaurantSection(restaurants: restaurants);
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
