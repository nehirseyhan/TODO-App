import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dashboard/providers/dashboard_providers.dart';
import '../../dashboard/presentation/widgets/coin_counter_action.dart';
import '../data/furniture_catalog.dart';
import '../models/furniture_item.dart';

const _bgSalmon = Colors.white;
const _darkPurple = Color.fromARGB(255, 54, 9, 82);
const _textBlack = Colors.black;
const _emptyHouseAsset = 'house-and-items/empty-house.png';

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
            padding: const EdgeInsets.only(right: 16),
            child: statsAsync.when(
              data: (stats) => CoinCounterAction(coins: stats.coins),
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
            final active = stats.activeFurniture.toSet();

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
                  _RoomPreview(activeFurniture: active),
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
                        final isActive = active.contains(item.id);

                        return _FurnitureCard(
                          item: item,
                          purchased: purchased,
                          isActive: isActive,
                          onPrimaryAction: () async {
                            if (!purchased) {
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
                              return;
                            }

                            await ref
                                .read(dashboardRepositoryProvider)
                                .setFurnitureActive(
                                  itemId: item.id,
                                  isActive: !isActive,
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
  const _RoomPreview({required this.activeFurniture});

  final Set<String> activeFurniture;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Image.asset(
              _emptyHouseAsset,
              fit: BoxFit.contain,
            ),
          ),
          for (final item in kFurnitureCatalog)
            if (activeFurniture.contains(item.id))
              Positioned(
                left: item.leftPos,
                top: item.topPos,
                child: Image.asset(
                  item.assetPath,
                  width: item.width,
                  height: item.height,
                  fit: BoxFit.contain,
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
    required this.isActive,
    required this.onPrimaryAction,
  });

  final FurnitureItem item;
  final bool purchased;
  final bool isActive;
  final VoidCallback onPrimaryAction;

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
                  child: Image.asset(
                    item.assetPath,
                    fit: BoxFit.contain,
                    width: 90,
                    height: 70,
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
                onPressed: onPrimaryAction,
                style: FilledButton.styleFrom(
                  backgroundColor: purchased
                      ? (isActive ? _darkPurple : _darkPurple)
                      : Colors.grey.shade500,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  !purchased
                      ? 'Buy'
                      : isActive
                      ? 'Remove'
                      : 'Use',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
