import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

/// A customizable carousel slider that displays
/// a series of items with smooth page indicators.
///
/// The `CustomCarouselView` widget is built using the `carousel_slider`
/// and `smooth_page_indicator` packages.
///
class CustomCarouselView extends StatefulWidget {
  /// Creates a `CustomCarouselView` widget.
  ///
  /// The [itemCount] and [itemBuilder] parameters are required.
  ///
  /// - [itemCount]: The total number of items in the carousel.
  /// - [itemBuilder]: A function that returns a widget for a given index.
  /// - [options]: Optional configuration options for the carousel.
  const CustomCarouselView({
    required this.itemCount,
    required this.options,
    required this.itemBuilder,
    super.key,
  });

  /// The number of items to display in the carousel.
  final int itemCount;

  /// Optional settings for the carousel, such as height,
  /// autoPlay, and viewportFraction.
  final CarouselOptions options;

  /// A builder function that creates the widget for each item in the carousel.
  final ExtendedIndexedWidgetBuilder itemBuilder;

  @override
  State<CustomCarouselView> createState() => _CustomCarouselViewState();
}

class _CustomCarouselViewState extends State<CustomCarouselView> {
  /// The index of the currently selected dot in the page indicator.
  int selectedDot = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CarouselSlider.builder(
          itemCount: widget.itemCount,
          options: widget.options.copyWith(
            onPageChanged: (int index, reason) {
              return setState(() => selectedDot = index);
            },
          ),
          itemBuilder: widget.itemBuilder,
        ),
        if (widget.itemCount > 1) ...{
          Positioned(
            bottom: AppDimens.x5s,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedSmoothIndicator(
                count: widget.itemCount,
                activeIndex: selectedDot,
                effect: WormEffect(
                  dotHeight: AppDimens.x5s,
                  dotWidth: AppDimens.x5s,
                  activeDotColor: context.secondary,
                ),
              ),
            ),
          ),
        },
      ],
    );
  }
}
