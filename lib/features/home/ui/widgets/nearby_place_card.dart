import 'package:flutter/material.dart';

import 'package:dalelak/core/widgets/access_card.dart';

import '../../data/model/nearby_place.dart';

class NearbyPlaceCard extends StatelessWidget {
  const NearbyPlaceCard({
    super.key,
    required this.place,
    this.isAr = false,
    this.onTap,
  });

  final NearbyPlace place;
  final bool isAr;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final name = isAr ? place.nameAr : place.nameEn;
    return SizedBox(
      width: 280,
      child: AccessCard(
        title: name,
        rating: place.rating,
        distance: place.distance,
        hasWheelchair: place.hasWheelchair,
        hasElevator: place.hasElevator,
        hasAccessibleBathroom: place.hasAccessibleBathroom,
        hasBraille: place.hasBraille,
        onTap: onTap,
      ),
    );
  }
}
