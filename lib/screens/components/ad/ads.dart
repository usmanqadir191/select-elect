import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:video_player/video_player.dart';

class CommonAds extends StatefulWidget {
  const CommonAds({super.key});

  @override
  State<CommonAds> createState() => _CommonAdsState();
}

class _CommonAdsState extends State<CommonAds> {
  VideoPlayerController? videoPlayerController;
  int carouselActiveIndex = 0;

  @override
  void initState() {
    log("adsVideo");
    log("-->${adsData[2]['data']}");
    videoPlayerController = VideoPlayerController.asset(
      adsData[2]['data'],
    )
      ..initialize()
      ..setLooping(true)
      ..setVolume(0.5);
    videoPlayerController?.play();
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    videoPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 358.w,
      //height: 248.h,
      child: Column(
        children: [
          // SizedBox(height: 200, width: 350.w, child: VideoPlayer(videoPlayerController!)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 0.h),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CarouselSlider.builder(
                itemCount: adsData.length,
                itemBuilder: (context, index, realIndex) {
                  return adsData[index]['type'] == "image"
                      ? Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            image: DecorationImage(
                              image: AssetImage(adsData[index]['data']),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : VideoPlayer(
                          videoPlayerController!,
                        );
                },
                options: CarouselOptions(
                  autoPlay: true,
                  aspectRatio: 12 / 8,
                  autoPlayInterval: const Duration(seconds: 3),
                  viewportFraction: 1,
                  enlargeCenterPage: true,
                  enlargeStrategy: CenterPageEnlargeStrategy.height,
                  enableInfiniteScroll: false,
                  onPageChanged: (index, reason) =>
                      setState(() => carouselActiveIndex = index),
                ),
              ),
            ),
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Center(
              child: AnimatedSmoothIndicator(
                activeIndex: carouselActiveIndex,
                count: adsData.length,
                effect: CustomizableEffect(
                  dotDecoration: DotDecoration(
                    width: 6.w,
                    height: 6.h,
                    color: AppColors.generalTertiary,
                    borderRadius: BorderRadius.circular(100.r),
                    dotBorder: DotBorder(
                      width: 1.0.sp,
                      color: AppColors.generalTertiary,
                    ),
                  ),
                  activeDotDecoration: DotDecoration(
                    width: 32.w,
                    height: 8.h,
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
