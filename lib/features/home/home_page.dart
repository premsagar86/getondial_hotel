import 'package:flutter/material.dart';
import '../../core/widgets/app_navbar.dart';
import '../../core/widgets/app_footer.dart';
import 'widgets/hero_section.dart';
import 'widgets/popular_destinations.dart';
import 'widgets/recommended_hotels.dart';
import 'widgets/exclusive_offers.dart';
import 'widgets/trending_cities.dart';
import 'widgets/luxury_collections.dart';
import 'widgets/testimonials_section.dart';
import 'widgets/app_download_banner.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _controller = ScrollController();
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final isScrolled = _controller.offset > 40;
      if (isScrolled != _scrolled) setState(() => _scrolled = isScrolled);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _controller,
            child: const Column(
              children: [
                HeroSection(),
                PopularDestinations(),
                RecommendedHotels(),
                ExclusiveOffers(),
                TrendingCities(),
                LuxuryCollections(),
                TestimonialsSection(),
                AppDownloadBanner(),
                AppFooter(),
              ],
            ),
          ),
          Positioned(top: 0, left: 0, right: 0, child: AppNavBar(isScrolled: _scrolled)),
        ],
      ),
    );
  }
}
