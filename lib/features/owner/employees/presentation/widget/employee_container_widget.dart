import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:skeletonizer/skeletonizer.dart';

Widget circularChartPlaceholder(BuildContext context) {
  return Center(
    child: Skeletonizer(
      enabled: true,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer circle
          Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.shimmerBase,
            ),
          ),
          // Inner hollow circle
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.shimmerBase,
            ),
          ),
        ],
      ),
    ),
  );
}