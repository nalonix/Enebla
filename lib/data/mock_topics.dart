import '../models/topic.dart';

final mockTopics = <Topic>[
  Topic(
    id: 'topic_ethiopian',
    title: 'Ethiopian Cuisine',
    description:
        'Berbere lentils long-cooked poultry stews and shareable platters anchored by soft injera.',
    imageUrl: 'assets/images/topics/topic_ethiopian.jpg',
    recipeCount: 18,
    saves: 1240,
  ),
  Topic(
    id: 'topic_italian',
    title: 'Italian',
    description:
        'Hand-cut pasta layered ragù blistered pizzas and restrained northern techniques done at home.',
    imageUrl: 'assets/images/topics/topic_italian.jpg',
    recipeCount: 24,
    saves: 2890,
  ),
  Topic(
    id: 'topic_vegan',
    title: 'Vegan',
    description:
        'Plant proteins bold spices dairy-free comforts that still crave a second scoop.',
    imageUrl: 'assets/images/topics/topic_vegan.jpg',
    recipeCount: 31,
    saves: 3560,
  ),
  Topic(
    id: 'topic_quick_meals',
    title: 'Quick Meals',
    description:
        'Thirty-ish minutes skillet wok smash-burger nights when the clock refuses to cooperate.',
    imageUrl: 'assets/images/topics/topic_quick_meals.jpg',
    recipeCount: 42,
    saves: 4102,
  ),
];
