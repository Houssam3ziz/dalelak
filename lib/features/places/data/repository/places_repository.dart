import '../model/place_model.dart';

abstract class PlacesRepository {
  Future<List<PlaceModel>> getPlaces();
}
