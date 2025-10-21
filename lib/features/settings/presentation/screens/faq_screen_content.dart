part of 'faq_screen.dart';

class _FaqDataScreenContent extends StatelessWidget {
  const _FaqDataScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FaqCubit>();
    final state = context.watch<FaqCubit>().state;

    // Extract date and list from state
    final List<FaqModelData> faqDetails = state.maybeWhen(
      loadData: (details) => details,
      orElse: () => [],
    );
    final loading = state.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );
    return Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        onRefresh: () async {},
        header: SecondaryAppbar(title: context.l10n.faq),
        mainView: mainView(context,faqDetails,loading),
      ),
    );
  }
  Widget mainView(BuildContext context, List<FaqModelData>? data, bool loading) {

    if (!loading && (data == null || data.isEmpty)) {
      return const EmptyFaqView();
    }


    final displayData = loading
        ? List.generate(3, (_) => const FaqModelData(question: '...', answer: '...'))
        : data!;

    return Skeletonizer(
      enabled: loading,
      effect: ShimmerEffect(
        baseColor: context.shimmerColor,
        highlightColor: context.shimmerColor,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: displayData.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final faq = displayData[index];
            return FAQCard(dataModel: faq);
          },
        ),
      ),
    );
  }



}
