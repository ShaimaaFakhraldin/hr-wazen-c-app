import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState.initial());

  // static const List<Map<String, String>> _defaultPages = [
  //   {
  //     'title': 'كل مهامك اليومية مرتبة وتحت تحكّمك الكامل',
  //     'description': 'تابع كل مهامك اليومية، نظّم أولوياتك، واشعر بالإنجاز حين تكمّل كل مهمة بخطوات سهلة وواضحة تساعدك في التركيز على شغلك.',
  //   },
  //   {
  //     'title': 'تواصل فوري وفعّال مع زملاءك وفريق العمل',
  //     'description': 'تواصل مع الفريق، تابع آخر التحديثات، واستفسر عن أي شيء يخص الموارد البشرية بشكل مباشر، وكل هذا من داخل التطبيق نفسه.',
  //   },
  //   {
  //     'title': 'أنجز مهامك بكل سهولة  من جوالك',
  //     'description': 'من خلال تطبيق وازن تقدر تراجع وتوافق على كل الطلبات والمعاملات الإدارية بضغطة زر، في أي وقت وأي مكان، وبشكل رسمي وآمن.',
  //   },
  // ];
  //
  // void loadPages() {
  //   emit(const OnboardingState.loaded(pages: _defaultPages, currentPage: 0));
  // }
  void loadPages(List<Map<String, String>> pages) {
    emit(OnboardingState.loaded(pages: pages, currentPage: 0));
  }
  void setCurrentPage(int index) {
    state.maybeWhen(
      loaded: (pages, _) {
        emit(OnboardingState.loaded(pages: pages, currentPage: index));
      },
      orElse: () {},
    );
  }


}
