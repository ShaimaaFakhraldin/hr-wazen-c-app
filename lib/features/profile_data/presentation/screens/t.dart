// part of 'profile_data_screen.dart';
//
// class _ProfileDataScreenContent extends StatefulWidget {
//   const _ProfileDataScreenContent({super.key, required this.profileData});
//   final ProfileModel profileData;
//
//   @override
//   State<_ProfileDataScreenContent> createState() =>
//       _ProfileDataScreenContentState();
// }
//
// class _ProfileDataScreenContentState extends State<_ProfileDataScreenContent> {
//   final phoneController = TextEditingController(text: "01210387863");
//
//   final emailController = TextEditingController(text: "shaimaa@gmail.com");
//
//   final nationalityController = TextEditingController(text: "Egption");
//
//   final nationalIdController = TextEditingController(text: "6525116251");
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.primary,
//       body: MainBody(
//         header: const SecondaryAppbar(title: 'Profile'),
//         mainView: mainView(context),
//       ),
//     );
//   }
//
//   Widget mainView(BuildContext context) {
//     return PageContainer(
//       child: Column(
//         children: [
//           ProfileAvatar(avatarUrl: widget.profileData.image),
//           const SizedBox(height: 15),
//
//           Text(
//             widget.profileData.name ?? '',
//             style: const TextStyle(
//               fontWeight: FontWeight.w700,
//               color: Colors.black,
//               fontSize: AppDimens.fontSize18,
//             ),
//           ),
//           Text(
//             widget.profileData.jobTitle ?? '',
//             style: const TextStyle(
//               color: Color(0xff5A5858),
//               fontWeight: FontWeight.w500,
//               fontSize: AppDimens.fontSize14,
//             ),
//           ),
//           const SizedBox(height: AppDimens.spaceXXXL),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               InputField(
//                 label: context.l10n.email,
//                 prefix: Container(
//                   padding: const EdgeInsets.all(11),
//                   height: 20,
//                   width: 20,
//                   child: Assets.svg.icMail.svg(),
//                 ),
//                 controller: emailController,
//               ),
//
//               const SizedBox(height: AppDimens.spaceXXL),
//               InputField(
//                 label: 'Phone',
//                 prefix: Container(
//                   padding: const EdgeInsets.all(11),
//                   height: 20,
//                   width: 20,
//                   child: Assets.svg.icCall.svg(),
//                 ),
//                 controller: phoneController,
//               ),
//
//               const SizedBox(height: AppDimens.spaceXXL),
//               InputField(
//                 label: 'Nationality',
//                 prefix: Container(
//                   padding: const EdgeInsets.all(11),
//                   height: 20,
//                   width: 20,
//                   child: Assets.svg.icFlagOfSaud.svg(),
//                 ),
//                 controller: nationalityController,
//               ),
//
//               const SizedBox(height: AppDimens.spaceXXL),
//               InputField(
//                 label: 'NationalId',
//                 prefix: Container(
//                   padding: const EdgeInsets.all(11),
//                   height: 20,
//                   width: 20,
//                   child: Assets.svg.icCreditCard.svg(),
//                 ),
//                 controller: nationalIdController,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
