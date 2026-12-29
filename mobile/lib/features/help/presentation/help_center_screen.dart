import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/ui_constants.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_search_bar.dart';
import '../data/faq_content.dart';
import '../models/faq_item_model.dart';
import 'widgets/faq_expansion_card.dart';

/// Searchable Help Center & FAQ screen covering all CareerAI features.
class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final TextEditingController _searchController = TextEditingController();
  FaqCategory? _selectedCategory;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = FaqContent.filter(
      category: _selectedCategory,
      query: _searchQuery,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Help Center & FAQ'),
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
              hintText: 'Search questions, ATS, interviews...',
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
                  label: const Text('All Topics'),
                  selected: _selectedCategory == null,
                  selectedColor: AppColors.accent.withValues(alpha: 0.25),
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: UIConstants.spacing8),
                ...FaqCategory.values.map(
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
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: UIConstants.spacing20,
              vertical: UIConstants.spacing4,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${filteredItems.length} ${filteredItems.length == 1 ? 'article' : 'articles'} found',
                style: AppTextStyles.bodySmall,
              ),
            ),
          ),
          Expanded(
            child: filteredItems.isEmpty
                ? AppEmptyState(
                    icon: Icons.help_outline,
                    title: 'No matching help articles',
                    message: 'Try clearing your search or choosing another topic.',
                    actionLabel: 'Show All Topics',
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
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      return FaqExpansionCard(item: filteredItems[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

