import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class BottomNavCubit extends Cubit<BottomNavState> {
  BottomNavCubit(this.localStorage) : super(const BottomNavState.initial());
  final LocalStorage localStorage;

  final PageController pageController = PageController();

  int currentPage = 0;

  void changePage({required int page}) {
    onPageChanged(page: page);
    if (pageController.hasClients) {
      pageController.jumpToPage(page);
    }
  }

  void reset() {
    currentPage = 0;
    emit(const BottomNavState.initial());
  }
  void onPageChanged({required int page}) {
    if (currentPage == page) return;
    currentPage = page;
    emit(BottomNavState.pageChanged(index: page));
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }

  @override
  void emit(BottomNavState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
