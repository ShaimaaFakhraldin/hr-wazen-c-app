part of 'reports_scene.dart';
// class ReportsSceneContent extends StatefulWidget {
//   const ReportsSceneContent({super.key});
//
//   @override
//   State<ReportsSceneContent> createState() => _ReportsSceneContentState();
// }
//
// class _ReportsSceneContentState extends State<ReportsSceneContent> {
//   String selectedDashboardItem = 'Attendance';
//   List<MonthAttendanceData> attendanceData = [];
//   @override
//   void initState() {
//     super.initState();
//     //fetchAttendanceData();
//   }
//
//   // Future<void> fetchAttendanceData() async {
//   //   // TODO: Replace this with actual API call
//   //   setState(() {
//   //     attendanceData = [
//   //       MonthAttendanceData(
//   //         month: 'june',
//   //         year: '2025',
//   //         delayValue: '4 hours',
//   //         delayCurrent: 4,
//   //         delayTotal: 5,
//   //         absenceValue: '15 days',
//   //         absenceCurrent: 15,
//   //         absenceTotal: 20,
//   //         attendanceTotal: 30,
//   //         attendanceCurrent: 15,
//   //         attendanceValue: '15 days',
//   //         items: [
//   //           AttendanceItem(label: "2000 ريال", value: "راتب / 15فبراير 2025", type:"1"),
//   //            AttendanceItem(label: "2000 ريال", value: "خصومات / 15فبراير 2025", type:"2")
//   //         ],
//   //
//   //       ),
//   //       MonthAttendanceData(
//   //           month: 'July',
//   //           year: '2025',
//   //           delayValue: '4 hours',
//   //           delayCurrent: 4,
//   //           delayTotal: 5,
//   //           absenceValue: '15 days',
//   //           absenceCurrent: 15,
//   //           absenceTotal: 20,
//   //           attendanceTotal: 30,
//   //           attendanceCurrent: 15,
//   //           attendanceValue: '15 days', items: [],
//   //
//   //       ),
//   //     ];
//   //   });
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       backgroundColor:AppColors.primary,
//       appBar: CustomAppBar(
//         name: 'Elasaby',
//         job: 'Mobile Developer',
//         image: ''
//       ),
//     body: Column(
//       children: [
//         Expanded(
//           child: GridView.count(
//             padding: const EdgeInsets.all(16),
//             crossAxisCount: 3,
//             mainAxisSpacing: 12,
//             crossAxisSpacing: 12,
//             children:  [
//               context.l10n.holidays,
//               context.l10n.permissions,
//               context.l10n.attendance,
//               context.l10n.files,
//               context.l10n.overTime,
//               context.l10n.finance,
//             ].map((title) {
//               return DashboardItem(
//                 title: title,
//                 isSelected: selectedDashboardItem == title,
//                 onTap: () {
//                   setState(() {
//                     selectedDashboardItem = title;
//                   });
//                 },
//               );
//             }).toList(),
//           ),
//         ),
//         Expanded(
//           flex: 2,
//           child: Column(
//             children: [
//               const SizedBox(height: 24),
//               Center(
//                 child: Container(
//                   height: 6,
//                   width: 55,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withValues(alpha: 0.3),
//                     borderRadius: BorderRadius.circular(24),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Expanded(
//                 child: Container(
//                   width: double.infinity,
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(32),
//                       topRight: Radius.circular(32),
//                     ),
//                   ),
//
//                   child: _buildBottomContent(),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),);
//   }
//
// Widget _buildBottomContent() {
//     attendanceData=ReportsData.getReportsData();
//   if (selectedDashboardItem == context.l10n.attendance) {
//     return AttendanceDetailsScreen(data: attendanceData);
//   }
//   else if (selectedDashboardItem == context.l10n.holidays) {
//     return HolidaysWidget(data: attendanceData);
//   }
//   else if (selectedDashboardItem == context.l10n.files) {
//     return FilesWidgets(data: attendanceData);
//   }
//   else if (selectedDashboardItem == context.l10n.finance) {
//     return FinanceWidget(data: attendanceData);
//   }
//   else if (selectedDashboardItem == context.l10n.overTime) {
//     return OverTimeWidget(data: attendanceData);
//   }
//   else if (selectedDashboardItem == context.l10n.permissions) {
//     return PermissionsWidget(data: attendanceData);
//   }
//   else {
//     return Center(child: Text(context.l10n.chooseItem));
//   }
// }
// }

class ReportsSceneContent extends StatelessWidget {
  const ReportsSceneContent({super.key});


  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return  Scaffold(
      backgroundColor:AppColors.primary,
      appBar: CustomAppBar(
          name: 'Elasaby',
          job: 'Mobile Developer',
          image: ''
      ),
      body:BlocBuilder<ReportsCubit, ReportsState>(
    builder: (context,state){
      return state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        attendanceLoaded: (data) => _buildMainLayout(context,
            l10n.attendance,data),
        holidaysLoaded: (data) => _buildMainLayout(context,
            l10n.holidays, data),
        filesLoaded: (data) => _buildMainLayout(context,
            l10n.files, data),
        financeLoaded: (data) => _buildMainLayout(context,
            l10n.finance, data),
        overTimeLoaded: (data) => _buildMainLayout(context,
            l10n.overTime, data),
        permissionsLoaded: (data) => _buildMainLayout(context,
            l10n.permissions, data),
         loading: () => const Center(child: CircularProgressIndicator()),
         error: (String message) => const Center() ,
      );
    },
      ),
    );
  }

  Widget _buildMainLayout(
      BuildContext context, String selectedItem, List<dynamic> data)
  {
    final l10n = context.l10n;
    return Column(
      children: [
        SizedBox(
          height:context.screenHeight <750?
          context.screenHeight *.3:
          context.screenHeight *.24,
          child: GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            crossAxisCount: 3,
            mainAxisSpacing: 14,
            crossAxisSpacing: 22,
            childAspectRatio: 1.3,
            children: [
              l10n.attendance,
              l10n.permissions,
              l10n.holidays,
              l10n.finance,
              l10n.overTime,
              l10n.files,
            ].map((title) {
              return DashboardItem(
                title: title,
                isSelected: selectedItem == title,
                onTap: () {
                  context.read<ReportsCubit>().fetchByItem(context,title);
                },
              );
            }).toList(),
          ),
        ),
        Expanded(
          flex: 2,
          child: Column(
            children: [
              const SizedBox(height: 14),
              Center(
                child: Container(
                  height: 6,
                  width: 55,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(77),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 10),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: _buildBottomContent(context, selectedItem, data),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomContent<T>(
      BuildContext context, String selectedItem, List<T> data)
  {
    final l10n = context.l10n;
    if (selectedItem == l10n.attendance) {
      return AttendanceDetailsScreen(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.holidays) {
      return HolidaysWidget(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.files) {
      return FilesWidgets(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.finance) {
      return FinanceWidget(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.overTime) {
      return OverTimeWidget(data: data.cast<MonthAttendanceData>());
    } else if (selectedItem == l10n.permissions) {
      return PermissionsWidget(data: data.cast<MonthAttendanceData>());
    } else {
      return Center(child: Text(l10n.chooseItem));
    }
  }
}
