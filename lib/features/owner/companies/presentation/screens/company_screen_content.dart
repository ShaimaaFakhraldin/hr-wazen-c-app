part of 'company_screen.dart';

class _OwnnerCompanyScreenContent extends StatefulWidget {
  const _OwnnerCompanyScreenContent({super.key});

  @override
  State<_OwnnerCompanyScreenContent> createState() =>
      _OwnnerCompanyScreenContentState();
}

class _OwnnerCompanyScreenContentState
    extends State<_OwnnerCompanyScreenContent> {

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        header: SecondaryAppbar(title: context.l10n.companies),
        mainView: BlocConsumer<OwnerCompanyCubit, OwnerCompanyState>(
          listener: (context, state) {
            state.whenOrNull(
                switchLoading: (){
                  DialogLoading.showLoading(context: context);
                },
               success: (message){
                 Navigator.of(context, rootNavigator: true).pop();
                 context.read<OwnerBottomNavCubit>().changePage(page: 0);
                 context.read<AttendanceCubit>().loadCurrentUserModel();

                 context.successToast(message: message);

                 context.router.pushAndPopUntil(
                    OwnerDashboardRoute(),
                   predicate: (route) => false,
                 );
               },
                error: (message) {
                  Navigator.pop(context);
                  context.errorToast(message: message);
                },

            );
          },
          builder: (context, state) {
            final cubit = context.watch<OwnerCompanyCubit>();
            final isLoading = state.maybeWhen(
              loading: (load) => load,
              orElse: () => false,
            );

            List<OwnerCompanyModelDataCompanies> OwnerCompanies = state.maybeWhen(
              loadOwnerCompanies: (data, searchList) => searchList,
              orElse: () => cubit.companies?.data?.companies ?? [],
            );
            final hasData = OwnerCompanies.isNotEmpty;
            final showEmpty = !isLoading && !hasData;
            return Skeletonizer(
              enabled: isLoading,

              child: PageContainer(
                child: Column(
                  children: [

                    _buildSearchBar(showEmpty),
                    const SizedBox(height: 20),

                    Expanded(
                      child:
                      showEmpty?
                       EmptyView(emptyMessage: context.l10n.noCompanies,):
                      ListView.builder(
                        itemCount: isLoading ? 5 : OwnerCompanies.length,
                        itemBuilder: (context, index) {
                          if (isLoading) return const CompanyTile(name: 'Loading...', isSelected: false);

                          OwnerCompanyModelDataCompanies company = OwnerCompanies[index];
                          final isCurrentCompany = company.companyId != null &&
                              company.companyId == cubit.currentCompanyId;
                          return GestureDetector(
                            onTap: () {
                              if (isCurrentCompany) {
                                context.errorToast(
                                  message:
                                      context.l10n.cannotSelectCurrentCompany,
                                );
                                return;
                              }
                              if (company.id != null) {
                                context.read<OwnerCompanyCubit>().switchCompanyId(
                                  company.id!,
                                  true,
                                  displayCompanyId: company.companyId,
                                  companyNameAr: company.companyNameAr,
                                  companyNameEn: company.companyNameEn,
                                );
                              }
                            },
                            child: CompanyTile(
                              name: context.isArabic
                                  ? company.companyNameAr ?? ''
                                  : company.companyNameEn ?? '',
                              isSelected: isCurrentCompany,
                            ),
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
        onRefresh: () async {},
      ),
    );
  }

  // UI Helper: Search Bar
  Widget _buildSearchBar( bool read) {
    return InputField(
      readOnly: read,
      hint: context.l10n.searchNoOrLetter,
      onChanged: (value) {
        context
            .read<OwnerCompanyCubit>()
            .searchCompanies(value);
      },
      suffixIconConstraints:
      const BoxConstraints(
        minWidth: 40,
        minHeight: 40,
      ),
      suffix: InkWell(
        onTap: () {
          print('Search');
          // print(
          //   state.searchEmployees,
          // );
          if (controller.text
              .trim()
              .isEmpty)
            return;
          // context
          //     .read<EmployeeCubit>()
          //     .searchEmployees(
          //   controller.text,
          // );
        },
        child: Container(
          margin: EdgeInsets.only(
              left: 5,
              right: 5
          ),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: context
                .adaptiveContainerIconColor,
            //border: Border.all(color: context.shimmerBase),
            borderRadius:
            BorderRadius.circular(
              10,
            ),
          ),
          child: Center(
            child: Skeleton.replace(
              width: 24,
              height: 24,
              child: SvgPicture.asset(Assets.svg.icSearch.path),
            )
          ),
        ),
      ),
      floatingLabelBehavior:
      FloatingLabelBehavior
          .always,
      controller: controller,
    );
  }
}
