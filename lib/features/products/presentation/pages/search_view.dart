import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_form_field.dart';
import '../cubit/search_cubit.dart';
import '../cubit/search_state.dart';
import '../widgets/product_item.dart';
import 'details_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SearchCubit>().getCategories();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();

    return Scaffold(
      appBar: AppBar(title: Text('nav.search'.tr(context: context))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: AppFormField(
                    controller: _searchController,
                    hintText: 'search.hint'.tr(context: context),
                    showSearchIcon: true,
                    textInputAction: TextInputAction.search,
                    onChanged: (value) {
                      setState(() {});
                      if (value.trim().isEmpty) {
                        cubit.clearSearch();
                      }
                    },
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              cubit.clearSearch();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    cubit.searchProducts(_searchController.text);
                  },
                  child: Text('search.search'.tr(context: context)),
                ),
              ],
            ),
          ),
          BlocBuilder<SearchCubit, SearchState>(
            builder: (context, _) {
              final categories = cubit.categories;
              if (categories.isEmpty) return const SizedBox.shrink();
              return SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, index) {
                    final category = categories[index];
                    final isSelected =
                        cubit.selectedCategorySlug == category.slug;
                    return ChoiceChip(
                      label: Text(category.name),
                      selected: isSelected,
                      selectedColor: AppColors.primaryColor,
                      labelStyle: TextStyle(
                        color: isSelected ? AppColors.whiteColor : null,
                      ),
                      onSelected: (_) {
                        _searchController.clear();
                        cubit.searchByCategory(category.slug);
                        setState(() {});
                      },
                    );
                  },
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (state is SearchInitial) {
                  return Center(
                    child: Text(
                      'search.prompt'.tr(context: context),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.greyColor,
                      ),
                    ),
                  );
                }
                if (state is SearchLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is SearchFailure) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(state.message),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {
                            if (cubit.selectedCategorySlug != null) {
                              cubit.searchByCategory(
                                cubit.selectedCategorySlug!,
                              );
                            } else {
                              cubit.searchProducts(_searchController.text);
                            }
                          },
                          child: Text('common.retry'.tr(context: context)),
                        ),
                      ],
                    ),
                  );
                }
                if (state is SearchSuccess) {
                  if (state.products.isEmpty) {
                    return Center(child: Text('search.no_results'.tr(context: context)));
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: Text(
                          'search.results_found'.tr(
                            args: ['${state.products.length}'],
                          ),
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: state.products.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 14,
                                mainAxisSpacing: 14,
                                childAspectRatio: 0.72,
                              ),
                          itemBuilder: (context, index) {
                            final product = state.products[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DetailsScreen(product: product),
                                  ),
                                );
                              },
                              child: ProductItem(
                                product: product,
                                showPlus: true,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
