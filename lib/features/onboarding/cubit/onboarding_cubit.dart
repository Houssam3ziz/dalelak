import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repository/onboarding_repository.dart';

class OnboardingCubit extends Cubit<int> {
  OnboardingCubit(this._repository) : super(0);

  final OnboardingRepository _repository;

  static const int pageCount = 3;

  void nextPage() {
    if (state + 1 >= pageCount) return;
    emit(state + 1);
  }

  void setPage(int index) {
    if (index >= 0 && index < pageCount) emit(index);
  }

  Future<void> completeOnboarding() async {
    await _repository.setOnboardingCompleted();
  }
}
