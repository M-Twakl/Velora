import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_final_project/features/home_nav/screens/search/search_cubit.dart';
import '../../../core/helpers/app_colors.dart';
import '../../../core/helpers/app_text_styles.dart';
import '../../../core/helpers/product_item.dart';
import 'home/details/details_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  bool isTyping = false;
  String selectedCategory = "";

  @override
  void initState() {
    super.initState();

    focusNode.addListener(() {
      setState(() {
        isTyping = focusNode.hasFocus || searchController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit()..getCategories(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<SearchCubit>();

          return Scaffold(
            backgroundColor: AppColors.whiteColor,
            body: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 20.0,
                      left: 20.0,
                      right: 20.0,
                      bottom: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: searchController,
                            focusNode: focusNode,
                            onChanged: (value) {
                              setState(() {
                                isTyping =
                                    value.isNotEmpty || focusNode.hasFocus;
                              });
                            },
                            onSubmitted: (value) {
                              if (value.isNotEmpty) {
                                selectedCategory = "";
                                cubit.searchProducts(value);
                                focusNode.unfocus();
                              }
                            },
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              prefixIcon: Icon(
                                Icons.search,
                                color: AppColors.greyColor,
                              ),
                              suffixIcon: searchController.text.isNotEmpty
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.cancel_outlined,
                                        color: AppColors.greyColor,
                                      ),
                                      onPressed: () {
                                        searchController.clear();
                                        setState(() {});
                                      },
                                    )
                                  : null,
                              fillColor: Colors.grey.shade100,
                              filled: true,
                              hintText: 'Search products...',
                              hintStyle: TextStyle(
                                color: AppColors.greyColor,
                                fontSize: 16,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColors.primaryColor,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        GestureDetector(
                          onTap: () {
                            if (isTyping && searchController.text.isNotEmpty) {
                              selectedCategory = "";
                              cubit.searchProducts(searchController.text);
                              focusNode.unfocus();
                            } else {
                              focusNode.unfocus();
                              setState(() {
                                isTyping = false;
                              });
                            }
                          },
                          child: Text(
                            isTyping ? 'Search' : 'Cancel',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isTyping
                                  ? AppColors.primaryColor
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  BlocBuilder<SearchCubit, SearchState>(
                    builder: (context, state) {
                      if (cubit.categoriesList.isEmpty) return SizedBox();
                      return SizedBox(
                        height: 40,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          scrollDirection: Axis.horizontal,
                          itemCount: cubit.categoriesList.length,
                          separatorBuilder: (context, index) =>
                              SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final categorySlug =
                                cubit.categoriesList[index]['slug'];
                            final categoryName =
                                cubit.categoriesList[index]['name'];
                            final isSelected = selectedCategory == categorySlug;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedCategory = categorySlug;
                                  searchController.clear();
                                  focusNode.unfocus();
                                });
                                cubit.searchByCategory(categorySlug);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.primaryColor
                                        : Colors.grey.shade300,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    categoryName,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 15),
                  Expanded(
                    child: BlocBuilder<SearchCubit, SearchState>(
                      builder: (context, state) {
                        if (state is SearchInitial) {
                          return Center(
                            child: Text(
                              'Type something to search\nor select a category.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          );
                        }

                        if (state is SearchLoading) {
                          return Center(child: CircularProgressIndicator());
                        }

                        if (state is SearchFailure) {
                          return Center(child: Text(state.msg));
                        }

                        if (state is SearchSuccess) {
                          if (state.model.isEmpty) {
                            return Center(
                              child: Text(
                                'No results found',
                                style: AppTextStyles.kText18Black,
                              ),
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                  vertical: 10.0,
                                ),
                                child: Text(
                                  '${state.model.length} Results Found',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GridView.builder(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  itemCount: state.model.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 15,
                                        mainAxisSpacing: 20,
                                        childAspectRatio: 0.7,
                                      ),
                                  itemBuilder: (context, index) {
                                    final product = state.model[index];
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                DetailsScreen(product: product),
                                          ),
                                        );
                                      },
                                      child: ProductItem(
                                        product: product,
                                        showAddIcon: true,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          );
                        }
                        return SizedBox();
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
