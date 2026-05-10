import 'package:flutter/material.dart';
import '../../config.dart';
import '../../data/mock_cooks.dart';
import '../../data/mock_collections.dart';
import '../../data/mock_recipes.dart';
import '../../widgets/collection_grid_item.dart';
import '../../widgets/safe_asset_image.dart';
import '../../widgets/recipe_card.dart';
import '../collection/create_collection_sheet.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cook = mockCooks.first;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 240,
              pinned: true,
              backgroundColor: AppColors.background,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    SafeAssetImage(
                      assetPath: cook.coverImageUrl,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
              actions: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.settings, color: Colors.black87)),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 46,
                        backgroundColor: AppColors.surface,
                        child: ClipOval(
                          child: SafeAssetImage(
                            assetPath: cook.avatarUrl,
                            width: 92,
                            height: 92,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Center(child: Text(cook.name, style: AppTextStyles.heading)),
                    const SizedBox(height: 4),
                    Center(child: Text('@${cook.username}', style: AppTextStyles.smallLabel)),
                    const SizedBox(height: 12),
                    Center(child: Text(cook.bio, style: AppTextStyles.bodyText.copyWith(color: Colors.black54), textAlign: TextAlign.center)),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildCount('Followers', cook.followers),
                        _buildCount('Following', cook.following),
                        _buildCount('Recipes', mockRecipes.length),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Collections', style: AppTextStyles.sectionTitle),
                        TextButton(onPressed: () => showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))), builder: (_) => const CreateCollectionSheet()), child: const Text('Create')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverPersistentHeader(
              delegate: _ProfileTabBar(),
              pinned: true,
            ),
            SliverFillRemaining(
              child: TabBarView(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    child: GridView.builder(
                      itemCount: mockCollections.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 0.92),
                      itemBuilder: (context, index) => CollectionGridItem(collection: mockCollections[index]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    child: ListView(children: mockRecipes.map((recipe) => RecipeCard(recipe: recipe)).toList()),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCount(String label, int count) {
    return Column(
      children: [
        Text('$count', style: AppTextStyles.heading.copyWith(fontSize: 20)),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.smallLabel),
      ],
    );
  }
}

class _ProfileTabBar extends SliverPersistentHeaderDelegate {
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: AppColors.background,
      child: TabBar(
        labelColor: AppColors.text,
        unselectedLabelColor: Colors.black45,
        indicatorColor: AppColors.primary,
        tabs: const [Tab(text: 'Collections'), Tab(text: 'Recipes')],
      ),
    );
  }

  @override
  double get maxExtent => 56;

  @override
  double get minExtent => 56;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}
