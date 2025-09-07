import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class FilesListWidget extends StatelessWidget {
  const FilesListWidget({super.key, required this.docModel});
  final List<dynamic> docModel;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppDimens.spaceSmall10),
      itemCount: 9,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {},
          child: MainCardWidget(
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 48,
                      height: 48,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: SvgPicture.asset(
                              Assets.svg.icAttachmentPdf.path,
                            ),
                          ),
                          const Positioned(
                            bottom: 3,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Text(
                                'PDF',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  fontFamily: 'Bahij TheSansArabic',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'شهادة حضور دورة الوظيفة و الموظف',
                            style: TextStyle(
                              color: const Color(0xFF333333),
                              fontSize: 14,
                              fontFamily: 'Bahij TheSansArabic',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            'هذه الصورة تنص علي اثبات حضورك لدورة الموظف و الوظيفة',
                            style: TextStyle(
                              color: const Color(0xFF656565),
                              fontSize: 12,
                              fontFamily: 'Bahij TheSansArabic',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  alignment: AlignmentDirectional.centerEnd,
                  child: const Text(
                    '34 MB',
                    style: TextStyle(
                      color: Color(0xFF4F4F4F),
                      fontSize: 12,
                      fontFamily: 'Bahij TheSansArabic',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
