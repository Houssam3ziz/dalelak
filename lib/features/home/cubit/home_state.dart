import '../data/model/nearby_place.dart';
import '../data/model/place_category.dart';

class HomeState {
  const HomeState({
    this.categories = const [],
    this.places = const [],
    this.selectedCategoryId,
    this.searchQuery = '',
  });

  final List<PlaceCategory> categories;
  final List<NearbyPlace> places;
  final String? selectedCategoryId;
  final String searchQuery;
}
