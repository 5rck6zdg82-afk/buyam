import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final homeSectionsProvider = Provider<List<String>>((ref) {
  return const [
    'Dynamic Banners',
    'Featured Products',
    'Categories',
    'Flash Sales',
    'Recommended',
    'Nearby Stores',
  ];
});
