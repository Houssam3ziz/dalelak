import 'package:flutter/material.dart';

import 'package:dalelak/core/widgets/app_header.dart';
import 'package:dalelak/core/widgets/access_card.dart';
import 'package:dalelak/core/utils/rtl_utils.dart';

import '../data/model/place_model.dart';
import '../data/repository/places_repository_impl.dart';

class PlacesPage extends StatefulWidget {
  const PlacesPage({super.key});

  @override
  State<PlacesPage> createState() => _PlacesPageState();
}

class _PlacesPageState extends State<PlacesPage> {
  List<PlaceModel> _places = [];

  @override
  void initState() {
    super.initState();
    PlacesRepositoryImpl().getPlaces().then((list) {
      if (mounted) setState(() => _places = list);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Scaffold(
      appBar: const AppHeader(title: 'Places'),
      body: ListView.builder(
        padding: RtlUtils.paddingAll(16),
        itemCount: _places.length,
        itemBuilder: (context, index) {
          final p = _places[index];
          final name = isAr ? p.nameAr : p.nameEn;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AccessCard(
              title: name,
              rating: p.rating,
              distance: p.distance,
              hasWheelchair: p.hasWheelchair,
              hasElevator: p.hasElevator,
              hasAccessibleBathroom: p.hasAccessibleBathroom,
              hasBraille: p.hasBraille,
            ),
          );
        },
      ),
    );
  }
}
