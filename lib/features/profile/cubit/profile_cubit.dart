import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/model/user_preferences.dart';

class ProfileCubit extends Cubit<UserPreferences> {
  ProfileCubit() : super(const UserPreferences());

  void setLocale(String? code) {
    emit(UserPreferences(
      localeLanguageCode: code,
      themeModeIndex: state.themeModeIndex,
      showOnlyWheelchairAccessible: state.showOnlyWheelchairAccessible,
    ));
  }

  void setThemeModeIndex(int index) {
    emit(state.copyWith(themeModeIndex: index));
  }

  void setShowOnlyWheelchairAccessible(bool value) {
    emit(state.copyWith(showOnlyWheelchairAccessible: value));
  }
}

extension on UserPreferences {
  UserPreferences copyWith({
    String? localeLanguageCode,
    int? themeModeIndex,
    bool? showOnlyWheelchairAccessible,
  }) {
    return UserPreferences(
      localeLanguageCode: localeLanguageCode ?? this.localeLanguageCode,
      themeModeIndex: themeModeIndex ?? this.themeModeIndex,
      showOnlyWheelchairAccessible:
          showOnlyWheelchairAccessible ?? this.showOnlyWheelchairAccessible,
    );
  }
}
