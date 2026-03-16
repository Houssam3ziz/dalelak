class NearbyPlace {
  const NearbyPlace({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    this.imageUrl,
    this.distance,
    this.rating,
    this.hasWheelchair = false,
    this.hasElevator = false,
    this.hasAccessibleBathroom = false,
    this.hasBraille = false,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final String? imageUrl;
  final String? distance;
  final double? rating;
  final bool hasWheelchair;
  final bool hasElevator;
  final bool hasAccessibleBathroom;
  final bool hasBraille;
}
