import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/domain/use_cases/get_faq_use_case.dart';
import 'package:hr_wazen/features/settings/presentation/cubits/faq_state.dart';
import 'package:injectable/injectable.dart';


@injectable
class FaqCubit extends Cubit<FaqState> {
  FaqCubit(this.getFaqUseCase) : super(const FaqState.initial());
  final GetFaqUseCase getFaqUseCase;

  List<FaqModelData> allFaqData = [];


  Future<void> getFaqData(String type,bool isLoading) async {
    if (isLoading) {
      emit(const FaqState.loading());
    }
    try{
      final response = await getFaqUseCase.execute(type);
      response.fold(
            (failure) {
          emit(FaqState.error(failure.message));
        },
            (success) {
              allFaqData=success.data;
          emit(FaqState.loadData(success.data));
        },
      );
    }catch(e){
      emit(FaqState.error(e.toString()));
    }
  }
}
