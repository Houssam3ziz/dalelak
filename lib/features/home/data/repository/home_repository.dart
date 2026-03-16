import '../model/nearby_place.dart';
import '../model/place_category.dart';

abstract class HomeRepository {
  Future<List<PlaceCategory>> getCategories();
  Future<List<NearbyPlace>> getNearbyPlaces({String? categoryId, String? query});
}
