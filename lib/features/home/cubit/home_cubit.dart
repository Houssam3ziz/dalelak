import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/model/nearby_place.dart';
import '../data/model/place_category.dart';
import '../data/repository/home_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState());

  final HomeRepository _repository;

  Future<void> load() async {
    final categories = await _repository.getCategories();
    final places = await _repository.getNearbyPlaces();
    emit(state.copyWith(categories: categories, places: places));
  }

  void selectCategory(String? id) {
    emit(state.copyWith(selectedCategoryId: id));
  }

  void setSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }
}

extension on HomeState {
  HomeState copyWith({
    List<PlaceCategory>? categories,
    List<NearbyPlace>? places,
    String? selectedCategoryId,
    String? searchQuery,
  }) {
    return HomeState(
      categories: categories ?? this.categories,
      places: places ?? this.places,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
