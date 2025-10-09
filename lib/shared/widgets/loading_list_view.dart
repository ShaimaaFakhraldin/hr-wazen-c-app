import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingListView extends StatelessWidget {
  const LoadingListView({
    required this.child,
    this.type = LoadingListType.list,
    this.separatorWidget,
    super.key,
  });

  factory LoadingListView.column({required Widget child}) {
    return LoadingListView(type: LoadingListType.column, child: child);
  }

  factory LoadingListView.separated({
    required Widget child,
    required Widget separatorWidget,
  }) {
    return LoadingListView(
      type: LoadingListType.separated,
      separatorWidget: separatorWidget,
      child: child,
    );
  }

  final Widget child;
  final LoadingListType type;
  final Widget? separatorWidget;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case LoadingListType.column:
        return Skeletonizer(
          ignoreContainers: true,
          containersColor: context.shimmerColor,
          child: SizedBox(
            width: context.screenWidth,
            height: context.screenHeight,
            child: SingleChildScrollView(
              child: Column(children: List.generate(10, (index) => child)),
            ),
          ),
        );
      case LoadingListType.separated:
        return Skeletonizer(
          containersColor: context.shimmerColor,
          child: ListView.separated(
            shrinkWrap: true,
            itemBuilder: (context, index) => child,
            separatorBuilder: (context, index) {
              return separatorWidget ?? Divider(color: context.shimmerColor);
            },
            itemCount: 10,
          ),
        );
      case LoadingListType.list:
        return Skeletonizer(
          ignoreContainers: true,
          containersColor: context.shimmerColor,
          child: ListView(children: List.generate(10, (index) => child)),
        );
    }
  }
}
