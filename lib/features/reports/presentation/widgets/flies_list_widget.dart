import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/reports.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:injectable/injectable.dart';


class FilesListWidget extends StatelessWidget {
  const FilesListWidget({required this.docModel, super.key});
  final List<ReportsDataDataEntity> docModel;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppDimens.fXS),
      itemCount: docModel.length,
      itemBuilder: (context, index) {
        final data = docModel[index];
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
                            child:data.path == ''
                            ?SvgPicture.asset(Assets.svg.icAttachmentPdf.path,)
                            :Image.network(data.path ??''),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppDimens.fXS),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${data.attachableType}',
                            style: context.labelMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            '${data.description}',
                            style: context.labelSmall?.copyWith(
                              color: context.labelSmall?.color?.withValues(
                                alpha: .5,
                              ),
                              fontSize: 12,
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
                  child:Text(
                    '${data.sizeInMb}',
                    style: context.labelSmall?.copyWith(
                      color: context.labelSmall?.color?.withValues(
                        alpha: .5,
                      ),
                      fontSize: 12,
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
