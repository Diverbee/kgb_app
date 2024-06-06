import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:kgb/screens/home/widgets/home_job_swiper_grid.dart';
import 'package:kgb/screens/home/widgets/home_job_swiper_list.dart';
import 'package:kgb/screens/home/widgets/select_location.dart';

import './widgets/navigation_buttons.dart';

class HomeSection extends StatefulWidget {
  const HomeSection({super.key});

  @override
  State<HomeSection> createState() => _HomeSectionState();
}

class _HomeSectionState extends State<HomeSection> {
  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      child: SingleChildScrollView(
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 3 / 1,
              child: Swiper(
                itemCount: 3,
                autoplay: true,
                loop: true,
                pagination: const SwiperPagination(
                  alignment: Alignment.bottomLeft,
                  builder: SwiperPagination.dots,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    child: Placeholder(),
                  );
                },
              ),
            ),
            const HomeNavigationButtons(),
            const HomeSelectLocation(),
            const HomeJobSwiperGrid(),
            const HomeJobSwiperList(),
            const HomeJobSwiperList(),
          ],
        ),
      ),
    );
  }
}
