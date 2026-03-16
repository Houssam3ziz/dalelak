import '../model/place_model.dart';
import 'places_repository.dart';

class PlacesRepositoryImpl implements PlacesRepository {
  @override
  Future<List<PlaceModel>> getPlaces() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return const [
      PlaceModel(
        id: '1',
        nameEn: 'City Mall',
        nameAr: 'مول المدينة',
        rating: 4.5,
        distance: '0.5 km',
        hasWheelchair: true,
        hasElevator: true,
        hasAccessibleBathroom: true,
      ),
      PlaceModel(
        id: '2',
        nameEn: 'Green Cafe',
        nameAr: 'مقهى الأخضر',
        rating: 4.2,
        distance: '1.2 km',
        hasWheelchair: true,
        hasBraille: true,
      ),
      PlaceModel(
        id: '3',
        nameEn: 'Central Hospital',
        nameAr: 'المستشفى المركزي',
        rating: 4.8,
        distance: '2.0 km',
        hasWheelchair: true,
        hasElevator: true,
        hasAccessibleBathroom: true,
        hasBraille: true,
      ),
      PlaceModel(
        id: '4',
        nameEn: 'Park Plaza',
        nameAr: 'بارك بلازا',
        rating: 4.0,
        hasWheelchair: true,
      ),
    ];
  }
}
