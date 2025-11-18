import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../design_system/components/yuva_card.dart';
import '../../design_system/components/yuva_chip.dart';
import '../../design_system/components/yuva_scaffold.dart';
import '../../core/providers.dart';
import '../../data/models/cleaner.dart';
import '../../data/models/service_category.dart';
import 'package:yuva/l10n/app_localizations.dart';

final categoriesProvider = FutureProvider<List<ServiceCategory>>((ref) async {
  final categoryRepo = ref.read(categoryRepositoryProvider);
  return await categoryRepo.getCategories();
});

final featuredCleanersProvider = FutureProvider<List<Cleaner>>((ref) async {
  final cleanerRepo = ref.read(cleanerRepositoryProvider);
  return await cleanerRepo.getFeaturedCleaners();
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(currentUserProvider);
    final categoriesAsync = ref.watch(categoriesProvider);
    final cleanersAsync = ref.watch(featuredCleanersProvider);

    return YuvaScaffold(
      useGradientBackground: true,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.hello(user?.firstName ?? 'Invitado'),
                      style: YuvaTypography.hero(),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      decoration: InputDecoration(
                        hintText: l10n.searchPlaceholder,
                        prefixIcon: const Icon(Icons.search_rounded),
                      ),
                      readOnly: true,
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              sliver: SliverToBoxAdapter(
                child: Text(
                  l10n.categories,
                  style: YuvaTypography.sectionTitle(),
                ),
              ),
            ),
            categoriesAsync.when(
              data: (categories) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverToBoxAdapter(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: categories.map((category) {
                      return YuvaChip(
                        label: _getCategoryName(l10n, category.nameKey),
                        icon: _getCategoryIcon(category.icon),
                      );
                    }).toList(),
                  ),
                ),
              ),
              loading: () => const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, st) => SliverToBoxAdapter(
                child: Text('Error: $e'),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              sliver: SliverToBoxAdapter(
                child: Text(
                  l10n.featuredCleaners,
                  style: YuvaTypography.sectionTitle(),
                ),
              ),
            ),
            cleanersAsync.when(
              data: (cleaners) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final cleaner = cleaners[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildCleanerCard(context, cleaner, l10n),
                      );
                    },
                    childCount: cleaners.length,
                  ),
                ),
              ),
              loading: () => const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, st) => SliverToBoxAdapter(
                child: Text('Error: $e'),
              ),
            ),
            const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
          ],
        ),
      ),
    );
  }

  String _getCategoryName(AppLocalizations l10n, String nameKey) {
    switch (nameKey) {
      case 'categoryOnetime':
        return l10n.categoryOnetime;
      case 'categoryWeekly':
        return l10n.categoryWeekly;
      case 'categoryDeep':
        return l10n.categoryDeep;
      case 'categoryMoving':
        return l10n.categoryMoving;
      default:
        return nameKey;
    }
  }

  IconData _getCategoryIcon(String icon) {
    switch (icon) {
      case 'cleaning_services':
        return Icons.cleaning_services_rounded;
      case 'event_repeat':
        return Icons.event_repeat_rounded;
      case 'auto_awesome':
        return Icons.auto_awesome_rounded;
      case 'moving':
        return Icons.moving_rounded;
      default:
        return Icons.home_rounded;
    }
  }

  Widget _buildCleanerCard(BuildContext context, Cleaner cleaner, AppLocalizations l10n) {
    return YuvaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(cleaner.photoUrl),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            cleaner.name,
                            style: YuvaTypography.subtitle(),
                          ),
                        ),
                        if (cleaner.isVerified)
                          const Icon(
                            Icons.verified_rounded,
                            color: YuvaColors.primaryTeal,
                            size: 20,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: YuvaColors.accentGold,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.rating(cleaner.rating.toString(), cleaner.reviewCount),
                          style: YuvaTypography.caption(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            cleaner.bio,
            style: YuvaTypography.bodySmall(color: YuvaColors.textSecondary),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.perHour('\$${cleaner.pricePerHour}'),
                style: YuvaTypography.subtitle(color: YuvaColors.primaryTeal),
              ),
              Text(
                l10n.yearsExperience(cleaner.yearsExperience),
                style: YuvaTypography.caption(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
