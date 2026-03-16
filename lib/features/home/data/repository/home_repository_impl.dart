import '../model/nearby_place.dart';
import '../model/place_category.dart';
import 'home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  @override
  Future<List<PlaceCategory>> getCategories() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return const [
      PlaceCategory(id: 'all', labelEn: 'All', labelAr: 'الكل'),
      PlaceCategory(id: 'restaurant', labelEn: 'Restaurants', labelAr: 'مطاعم'),
      PlaceCategory(id: 'cafe', labelEn: 'Cafes', labelAr: 'مقاهي'),
      PlaceCategory(id: 'hospital', labelEn: 'Hospitals', labelAr: 'مستشفيات'),
      PlaceCategory(id: 'mall', labelEn: 'Malls', labelAr: 'مراكز تجارية'),
    ];
  }

  @override
  Future<List<NearbyPlace>> getNearbyPlaces({
    String? categoryId,
    String? query,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final list = [
      const NearbyPlace(
        id: '1',
        nameEn: 'City Mall',
        nameAr: 'مول المدينة',
        distance: '0.5 km',
        rating: 4.5,
        hasWheelchair: true,
        hasElevator: true,
        hasAccessibleBathroom: true,
      ),
      const NearbyPlace(
        id: '2',
        nameEn: 'Green Cafe',
        nameAr: 'مقهى الأخضر',
        distance: '1.2 km',
        rating: 4.2,
        hasWheelchair: true,
        hasBraille: true,
      ),
      const NearbyPlace(
        id: '3',
        nameEn: 'Central Hospital',
        nameAr: 'المستشفى المركزي',
        distance: '2.0 km',
        rating: 4.8,
        hasWheelchair: true,
        hasElevator: true,
        hasAccessibleBathroom: true,
        hasBraille: true,
      ),
    ];
    if (categoryId != null && categoryId != 'all') {
      return list.where((p) => p.id == p.id).toList();
    }
    if (query != null && query.isNotEmpty) {
      final q = query.toLowerCase();
      return list
          .where(
            (p) =>
                p.nameEn.toLowerCase().contains(q) ||
                p.nameAr.contains(query),
          )
          .toList();
    }
    return list;
  }
}
