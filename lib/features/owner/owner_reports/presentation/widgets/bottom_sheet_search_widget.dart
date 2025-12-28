// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:hr_wazen/config/config.dart';
// import 'package:hr_wazen/core/core.dart';
// import 'package:hr_wazen/features/owner/employees/employees.dart';
// import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
// import 'package:hr_wazen/gen/assets.gen.dart';
// import 'package:hr_wazen/shared/input_fields/input_field.dart';
//
// Widget bottomSheetContentWidget(BuildContext context ,OwnerCreditState  state,TextEditingController controller){
//   return Padding(
//       padding: const EdgeInsets.only(
//         top: 20,
//         left: 20,
//         right: 20,
//       ),
//       child: Column(
//         crossAxisAlignment:
//         CrossAxisAlignment.start,
//         children: [
//           Center(
//             child: Text(
//               context.l10n.search,
//               style: TextStyle(
//                 fontWeight:
//                 FontWeight.w600,
//               ),
//             ),
//           ),
//           SizedBox(
//             height: 10,
//           ),
//           InputField(
//             hint: 'اكتب رقم او حرف',
//             onChanged: (value) {
//               context
//                   .read<EmployeeCubit>()
//                   .searchEmployees(value);
//             },
//             suffixIconConstraints:
//             const BoxConstraints(
//               minWidth: 40,
//               minHeight: 40,
//             ),
//             suffix: InkWell(
//               onTap: () {
//                 print('Search');
//                 print(
//                   state.searchEmployees,
//                 );
//                 if (controller.text
//                     .trim()
//                     .isEmpty)
//                   return;
//                 context
//                     .read<EmployeeCubit>()
//                     .searchEmployees(
//                   controller.text,
//                 );
//               },
//               child: Container(
//                 margin: EdgeInsets.only(
//                   left: 5,
//                 ),
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: context
//                       .adaptiveContainerIconColor,
//                   //border: Border.all(color: context.shimmerBase),
//                   borderRadius:
//                   BorderRadius.circular(
//                     10,
//                   ),
//                 ),
//                 child: Center(
//                   child: SvgPicture.asset(
//                     Assets
//                         .svg
//                         .icSearch
//                         .path,
//                     width: 24,
//                     height: 24,
//                   ),
//                 ),
//               ),
//             ),
//             floatingLabelBehavior:
//             FloatingLabelBehavior
//                 .always,
//             controller: controller,
//           ),
//           SizedBox(
//             height: 10,
//           ),
//           const Divider(
//             color: ThemeColors
//                 .multiDropDownColor,
//           ),
//           Expanded(
//             child: ListView.separated(
//               itemCount: state
//                   .searchEmployees
//                   .length,
//               separatorBuilder: (_, __) =>
//               const SizedBox(
//                 height: 8,
//               ),
//               itemBuilder: (context, index) {
//                 final emp = state
//                     .searchEmployees[index];
//
//                 return Container(
//                   decoration: BoxDecoration(
//                     borderRadius:
//                     BorderRadius.circular(
//                       16,
//                     ),
//                     border: Border.all(
//                       color: const Color(
//                         0xffCBCBDC,
//                       ).withAlpha(50),
//                     ),
//                   ),
//                   child: ListTile(
//                     leading: ClipRRect(
//                       borderRadius:
//                       BorderRadius.circular(
//                         10,
//                       ),
//                       child: Assets
//                           .images
//                           .avatar
//                           .image(
//                         width: 50,
//                         height: 50,
//                         fit: BoxFit
//                             .cover,
//                       ),
//                     ),
//                     title: Text(
//                       emp.employeeName ??
//                           '',
//                       style:
//                       const TextStyle(
//                         fontWeight:
//                         FontWeight
//                             .w600,
//                         fontSize: 16,
//                       ),
//                     ),
//                     subtitle: Text(
//                       emp.job?.nameEn ??
//                           '',
//                       style:
//                       const TextStyle(
//                         fontSize: 12,
//                       ),
//                     ),
//                     trailing: FaIcon(
//                       FontAwesomeIcons
//                           .eye,
//                       size: AppDimens.x3s,
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ) );
// }