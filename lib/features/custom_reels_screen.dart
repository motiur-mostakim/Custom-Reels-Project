import 'package:flutter/material.dart';
import 'package:reels_example_flutter/features/widgets/reel_item.dart';

class CustomReelsScreen extends StatefulWidget {
  const CustomReelsScreen({super.key});

  @override
  State<CustomReelsScreen> createState() => _CustomReelsScreenState();
}

class _CustomReelsScreenState extends State<CustomReelsScreen> {
  final PageController _pageController = PageController();

  final List<String> videoUrls = [
    "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: videoUrls.length,
        itemBuilder: (context, index) {
          return ReelItem(videoUrl: videoUrls[index]);
        },
      ),
    );
  }
}