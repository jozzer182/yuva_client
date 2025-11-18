import 'package:flutter/material.dart';
import '../../design_system/components/yuva_scaffold.dart';
import '../../design_system/typography.dart';
import '../../design_system/colors.dart';
import 'package:yuva/l10n/app_localizations.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return YuvaScaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.search,
                style: YuvaTypography.title(),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: l10n.searchPlaceholder,
                  prefixIcon: Icon(
                    Icons.search,
                    color: isDark ? Colors.white54 : YuvaColors.textSecondary,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            setState(() {
                              _searchController.clear();
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: isDark ? YuvaColors.darkSurface : Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: isDark ? Colors.white12 : YuvaColors.textTertiary.withValues(alpha: 0.3),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: isDark ? Colors.white12 : YuvaColors.textTertiary.withValues(alpha: 0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: isDark ? YuvaColors.darkPrimaryTeal : YuvaColors.primaryTeal,
                      width: 2,
                    ),
                  ),
                ),
                onChanged: (value) => setState(() {}),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.searchFilters,
                style: YuvaTypography.subtitle(),
              ),
              const SizedBox(height: 12),
              _buildFilterChip(
                context,
                icon: Icons.attach_money,
                label: l10n.priceRange,
                isDark: isDark,
              ),
              const SizedBox(height: 8),
              _buildFilterChip(
                context,
                icon: Icons.star,
                label: 'Calificación',
                isDark: isDark,
              ),
              const SizedBox(height: 8),
              _buildFilterChip(
                context,
                icon: Icons.calendar_today,
                label: l10n.availability,
                isDark: isDark,
              ),
              const SizedBox(height: 32),
              Expanded(
                child: Center(
                  child: Text(
                    l10n.searchResults,
                    style: YuvaTypography.body(color: YuvaColors.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isDark,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Implement filter functionality
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? YuvaColors.darkSurface : Colors.white,
          border: Border.all(
            color: isDark ? Colors.white12 : YuvaColors.textTertiary.withValues(alpha: 0.3),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isDark ? Colors.white70 : YuvaColors.textSecondary,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: YuvaTypography.body(),
            ),
          ],
        ),
      ),
    );
  }
}
