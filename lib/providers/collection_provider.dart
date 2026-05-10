import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_collections.dart';
import '../models/collection.dart';

final collectionsProvider = Provider<List<Collection>>(
  (ref) => mockCollections,
);

final userCollectionsProvider = Provider<List<Collection>>((ref) {
  return ref.watch(collectionsProvider);
});
