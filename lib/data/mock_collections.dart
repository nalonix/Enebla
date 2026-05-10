import '../models/collection.dart';

final mockCollections = <Collection>[
  Collection(
    id: 'collection_1',
    title: 'Injera Sundays',
    description:
        'Stews lentils and spiced clarifications for the leisurely platter spread.',
    imageUrls: [
      'assets/images/collections/collection_1a.jpg',
      'assets/images/collections/collection_1b.jpg',
      'assets/images/collections/collection_1c.jpg',
    ],
    recipeCount: 12,
    saves: 218,
    isPublic: true,
    cookId: 'cook_1',
  ),
  Collection(
    id: 'collection_2',
    title: 'Handmade Pasta Lab',
    description:
        'Egg dough slow sauces and blistered pizzas from bench to table.',
    imageUrls: [
      'assets/images/collections/collection_2a.jpg',
      'assets/images/collections/collection_2b.jpg',
      'assets/images/collections/collection_2c.jpg',
    ],
    recipeCount: 15,
    saves: 942,
    isPublic: true,
    cookId: 'cook_2',
  ),
  Collection(
    id: 'collection_3',
    title: 'Smoke Fire Americana',
    description:
        'Brined fried classics smash burgers backyard glaze all comfort no fuss.',
    imageUrls: [
      'assets/images/collections/collection_3a.jpg',
      'assets/images/collections/collection_3b.jpg',
      'assets/images/collections/collection_3c.jpg',
    ],
    recipeCount: 9,
    saves: 156,
    isPublic: false,
    cookId: 'cook_3',
  ),
  Collection(
    id: 'collection_4',
    title: 'Wok Glow Vegan Hits',
    description:
        'High-heat tofu noodles and boldly sauced bowls from weeknight playbook.',
    imageUrls: [
      'assets/images/collections/collection_4a.jpg',
      'assets/images/collections/collection_4b.jpg',
      'assets/images/collections/collection_4c.jpg',
    ],
    recipeCount: 11,
    saves: 630,
    isPublic: true,
    cookId: 'cook_5',
  ),
];
