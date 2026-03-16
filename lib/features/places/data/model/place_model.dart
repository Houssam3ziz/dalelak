class PlaceModel {
  const PlaceModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    this.rating,
    this.distance,
    this.hasWheelchair = false,
    this.hasElevator = false,
    this.hasAccessibleBathroom = false,
    this.hasBraille = false,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final double? rating;
  final String? distance;
  final bool hasWheelchair;
  final bool hasElevator;
  final bool hasAccessibleBathroom;
  final bool hasBraille;
}
