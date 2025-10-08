import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/handle_widget.dart';

class SecondaryAppbar extends StatelessWidget {
  const SecondaryAppbar({
    required this.title,
    this.withMore = false,
    super.key,
  });
  final String title;
  final bool withMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(
          // bottomLeft: Radius.circular(20),
          // bottomRight: Radius.circular(20),
        ),
      ),
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).viewPadding.top,
        right: 5,
        left: 5,
      ),
      height: 130,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: AppColors.whiteText,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                if (withMore)
                  IconButton(
                    icon: const Icon(
                      Icons.more_vert,
                      color: AppColors.whiteText,
                    ),
                    onPressed: () {},
                  )
                else
                  const SizedBox(
                    width: 50,
                  ),
              ],
            ),
          ),
          Visibility(
            // visible: !withMore,
            child: Center(
              child: Assets.images.notification1.svg(),
            ),
          ),
          // const HandleWidget(),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}
