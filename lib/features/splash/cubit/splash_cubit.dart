import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

/// Emits [true] when splash delay is complete and navigation can run.
class SplashCubit extends Cubit<bool> {
  SplashCubit() : super(false) {
    _timer = Timer(const Duration(seconds: 5), () => emit(true));
  }

  late final Timer _timer;

  @override
  Future<void> close() {
    _timer.cancel();
    return super.close();
  }
}
