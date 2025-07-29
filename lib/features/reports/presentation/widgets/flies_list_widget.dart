import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class FilesListWidget extends StatelessWidget {
  final List<dynamic> docModel;
  const FilesListWidget({super.key, required this.docModel});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: const BouncingScrollPhysics(),
      //  shrinkWrap: true,
        separatorBuilder: (context, index) =>
        const SizedBox(height: AppDimens.spaceSmall10),
        itemCount:9,
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(AppDimens.fontXXXL),
           // margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius:BorderRadius.circular(AppDimens.x7s)),
              shadows: const [
                BoxShadow(color: AppColors.filesBoxShadowColor,
                    blurRadius: 5, spreadRadius: 1),
              ],
            ),
            child: InkWell(
              onTap: () {
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    Assets.images.pdf.path,
                    // height: 34,
                    // width: 34,
                  ),
                  const SizedBox(width: 19),
                  const Flexible(
                    child: Text('ملف نموذج الشهر' ?? " ",
                      style:  TextStyle(
                        fontSize: AppDimens.fontSize14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                        //decoration: TextDecoration.underline,
                      ),
                      textAlign: TextAlign.center, // Centers the text
                    ),
                  ),


                ],
              ),
            ),
          );
        });
  }
}
