import 'package:flutter/material.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/two_text_row_widget.dart';
class TasfyaTabBarWidget extends StatefulWidget {
  const TasfyaTabBarWidget({super.key});

  @override
  State<TasfyaTabBarWidget> createState() => _TasfyaTabBarWidgetState();
}

class _TasfyaTabBarWidgetState extends State<TasfyaTabBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const TwoTextRowWidget(
            firstText: 'وقت الإنشاء',
            secondText: 'إعادة ضبط',
          ),

        ],
      ),
    );
  }
}
