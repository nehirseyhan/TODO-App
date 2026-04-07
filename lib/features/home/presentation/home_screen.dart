import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dashboard/providers/dashboard_providers.dart';
import '../data/furniture_catalog.dart';
import '../models/furniture_item.dart';

const _bgSalmon = Colors.white;
const _darkPurple = Color.fromARGB(255, 54, 9, 82);
const _lightBlue = Color.fromARGB(255, 1, 99, 212);
const _textBlack = Colors.black;
const _roomWall = Color(0xFFFFEFE6);
const _roomFloor = Color(0xFFFFE4D3);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(userStatsProvider);

    return Scaffold(
      backgroundColor: _bgSalmon,
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: statsAsync.when(
              data: (stats) => ActionChip(
                onPressed: () {},
                avatar: const Icon(
                  Icons.monetization_on_outlined,
                  size: 18,
                  color: _lightBlue,
                ),
                label: Text(
                  '${stats.coins}',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: _textBlack,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                backgroundColor: _lightBlue.withValues(alpha: 0.25),
                side: const BorderSide(color: Color(0x2940C4FF)),
                padding: const EdgeInsets.symmetric(horizontal: 6),
              ),
              loading: () => const SizedBox(height: 34, width: 34),
              error: (_, __) => const SizedBox.shrink(),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: statsAsync.when(
          data: (stats) {
            final unlocked = stats.unlockedFurniture.toSet();

            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Room',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: _textBlack,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _RoomPreview(unlockedFurniture: unlocked),
                  const SizedBox(height: 16),
                  Text(
                    'Furniture Store',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: _textBlack,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: GridView.builder(
                      itemCount: kFurnitureCatalog.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1.2,
                          ),
                      itemBuilder: (context, index) {
                        final item = kFurnitureCatalog[index];
                        final purchased = unlocked.contains(item.id);

                        return _FurnitureCard(
                          item: item,
                          purchased: purchased,
                          onBuy: purchased
                              ? null
                              : () async {
                                  final success = await ref
                                      .read(dashboardRepositoryProvider)
                                      .buyFurnitureItem(
                                        itemId: item.id,
                                        price: item.price,
                                      );

                                  if (!context.mounted || success) {
                                    return;
                                  }

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Not enough coins.'),
                                    ),
                                  );
                                },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text(error.toString())),
        ),
      ),
    );
  }
}

class _RoomPreview extends StatelessWidget {
  const _RoomPreview({required this.unlockedFurniture});

  final Set<String> unlockedFurniture;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: _roomWall,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _darkPurple.withValues(alpha: 0.35), width: 1.2),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 72,
            child: Container(color: _roomFloor),
          ),
          for (final item in kFurnitureCatalog)
            if (unlockedFurniture.contains(item.id))
              Positioned(
                left: item.leftPos,
                top: item.topPos,
                child: Container(
                  width: item.width,
                  height: item.height,
                  decoration: BoxDecoration(
                    color: item.placeholderColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _darkPurple.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item.name,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: _textBlack,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _FurnitureCard extends StatelessWidget {
  const _FurnitureCard({
    required this.item,
    required this.purchased,
    required this.onBuy,
  });

  final FurnitureItem item;
  final bool purchased;
  final VoidCallback? onBuy;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _darkPurple.withValues(alpha: 0.25)),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Container(
                  width: 64,
                  height: 46,
                  decoration: BoxDecoration(
                    color: item.placeholderColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            Text(
              item.name,
              style: textTheme.titleMedium?.copyWith(
                color: _textBlack,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${item.price} coins',
              style: textTheme.bodyMedium?.copyWith(color: _textBlack),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onBuy,
                style: FilledButton.styleFrom(
                  backgroundColor: purchased ? Colors.grey.shade400 : _darkPurple,
                  foregroundColor: Colors.white,
                ),
                child: Text(purchased ? 'Purchased' : 'Buy'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
