import 'package:flutter/material.dart';
import '../models/place.dart';

class MockPlaces {
  MockPlaces._();

  static const home = Place(
    id: 'p_home',
    name: 'Home',
    address: 'Viru väljak 4, Tallinn',
    icon: Icons.home_rounded,
    type: PlaceType.home,
  );

  static const work = Place(
    id: 'p_work',
    name: 'Work',
    address: 'Ülemiste City, Tallinn',
    icon: Icons.work_rounded,
    type: PlaceType.work,
  );

  static const List<Place> recentSearches = [
    Place(
      id: 'r1',
      name: 'Tallinn Airport',
      address: 'Lennujaama tee 12, Tallinn',
      icon: Icons.access_time_rounded,
      type: PlaceType.recent,
    ),
    Place(
      id: 'r2',
      name: 'Telliskivi Creative City',
      address: 'Telliskivi 60a, Tallinn',
      icon: Icons.access_time_rounded,
      type: PlaceType.recent,
    ),
    Place(
      id: 'r3',
      name: 'Balti Jaam Market',
      address: 'Kopli 1, Tallinn',
      icon: Icons.access_time_rounded,
      type: PlaceType.recent,
    ),
    Place(
      id: 'r4',
      name: 'Solaris Centre',
      address: 'Estonia pst 9, Tallinn',
      icon: Icons.access_time_rounded,
      type: PlaceType.recent,
    ),
  ];

  static const List<Place> searchSuggestions = [
    Place(
      id: 's1',
      name: 'Tallinn Old Town',
      address: 'Raekoja plats, Tallinn',
      icon: Icons.location_on_outlined,
    ),
    Place(
      id: 's2',
      name: 'Pirita Beach',
      address: 'Pirita tee, Tallinn',
      icon: Icons.location_on_outlined,
    ),
    Place(
      id: 's3',
      name: 'Rocca al Mare Shopping Centre',
      address: 'Paldiski mnt 102, Tallinn',
      icon: Icons.location_on_outlined,
    ),
    Place(
      id: 's4',
      name: 'T1 Mall of Tallinn',
      address: 'Peterburi tee 2, Tallinn',
      icon: Icons.location_on_outlined,
    ),
    Place(
      id: 's5',
      name: 'Kadriorg Park',
      address: 'A. Weizenbergi 37, Tallinn',
      icon: Icons.location_on_outlined,
    ),
  ];
}
