import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/ui_constants.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_search_bar.dart';
import '../../../core/widgets/app_section_header.dart';
import '../data/career_tips_catalog.dart';
import '../models/career_tip_model.dart';
import 'widgets/career_tip_card.dart';

/// Screen presenting curated Flutter, Resume, Interview, and Job Search playbooks.
class CareerTipsScreen extends StatefulWidget {
  const CareerTipsScreen({super.key});

  @override
  State<CareerTipsScreen> createState() => _CareerTipsScreenState();
}

class _CareerTipsScreenState extends State<CareerTipsScreen> {
  final TextEditingController _searchController = TextEditingController();
  TipCategory? _selectedCategory;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tips = CareerTipsCatalog.filterTips(
      category: _selectedCategory,
      query: _searchQuery,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Career Guides & Playbooks'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              UIConstants.spacing20,
              UIConstants.spacing12,
              UIConstants.spacing20,
              UIConstants.spacing8,
            ),
            child: AppSearchBar(
              controller: _searchController,
              hintText: 'Search Flutter, resume, interviews...',
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
              onClear: () {
                setState(() => _searchQuery = '');
              },
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: UIConstants.spacing20,
              vertical: UIConstants.spacing8,
            ),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All Guides'),
                  selected: _selectedCategory == null,
                  selectedColor: AppColors.accent.withValues(alpha: 0.25),
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: UIConstants.spacing8),
                ...TipCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: UIConstants.spacing8),
                    child: ChoiceChip(
                      label: Text(category.label),
                      selected: _selectedCategory == category,
                      selectedColor: AppColors.accent.withValues(alpha: 0.25),
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = selected ? category : null;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: tips.isEmpty
                ? AppEmptyState(
                    icon: Icons.article_outlined,
                    title: 'No matching guides',
                    message: 'Adjust your search term or select another category.',
                    actionLabel: 'Reset Filter',
                    onAction: () {
                      _searchController.clear();
                      setState(() {
                        _selectedCategory = null;
                        _searchQuery = '';
                      });
                    },
                  )
                : ListView.builder(
                    padding: UIConstants.screenPaddingLarge,
                    itemCount: tips.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: UIConstants.spacing12),
                          child: AppSectionHeader(
                            title: 'Curated Guides',
                            subtitle: '${tips.length} actionable engineering & career playbooks',
                            actionLabel: _selectedCategory != null ? 'Clear' : null,
                            onAction: _selectedCategory != null
                                ? () => setState(() => _selectedCategory = null)
                                : null,
                          ),
                        );
                      }
                      final tip = tips[index - 1];
                      return CareerTipCard(tip: tip);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

