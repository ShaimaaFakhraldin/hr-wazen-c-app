import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:injectable/injectable.dart';


part 'owner_bottom_nav_state.dart';
part 'owner_bottom_nav_cubit.freezed.dart';
@injectable
class OwnerBottomNavCubit extends Cubit<OwnerBottomNavState> {
  OwnerBottomNavCubit(this.localStorage) : super(const OwnerBottomNavState.initial());
  final LocalStorage localStorage;

  final PageController pageController = PageController();

  int currentPage = 0;

  void changePage({required int page}) {
    onPageChanged(page: page);
    if (pageController.hasClients) {
      pageController.jumpToPage(page);
    }
  }

  void onPageChanged({required int page}) {
    if (currentPage == page) return;
    currentPage = page;
    emit(OwnerBottomNavState.pageChanged(index: page));
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }

  @override
  void emit(OwnerBottomNavState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
