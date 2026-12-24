import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/circle_button.dart';
import '../../../../core/widgets/home_dot.dart';
import '../../../wishlist/presentation/cubit/wishlist_cubit.dart';
import '../../domain/entities/product_entity.dart';

class DetailsImage extends StatefulWidget {
  final ProductEntity product;

  const DetailsImage({super.key, required this.product});

  @override
  State<DetailsImage> createState() => _DetailsImageState();
}

class _DetailsImageState extends State<DetailsImage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.product.images.isNotEmpty
        ? widget.product.images
        : [widget.product.thumbnail];

    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(28),
          ),
          child: SizedBox(
            height: 360,
            width: double.infinity,
            child: PageView.builder(
              itemCount: images.length,
              onPageChanged: (i) => setState(() => _currentIndex = i),
              itemBuilder: (_, index) {
                return CachedNetworkImage(
                  imageUrl: images[index],
                  fit: BoxFit.cover,
                  placeholder: (_, _) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (_, _, _) => Container(
                    color: AppColors.greyShade200,
                    child: const Icon(Icons.image_not_supported, size: 48),
                  ),
                );
              },
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).padding.top + 8,
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleButton(
                icon: Icons.arrow_back,
                onTap: () => Navigator.of(context).pop(),
              ),
              BlocBuilder<WishlistCubit, WishlistState>(
                builder: (context, _) {
                  final isFav = context.read<WishlistCubit>().isFavorite(
                    widget.product.id,
                  );
                  return CircleButton(
                    icon: isFav ? Icons.favorite : Icons.favorite_border,
                    iconColor: isFav ? AppColors.redColor : Colors.black,
                    onTap: () async {
                      final added = await context
                          .read<WishlistCubit>()
                          .toggleWishlist(widget.product);
                      if (context.mounted) {
                        showSnackBar(
                          msg: added
                              ? 'wishlist.added'.tr(context: context)
                              : 'wishlist.removed'.tr(context: context),
                          type: AnimatedSnackBarType.info,
                          context: context,
                        );
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
        if (images.length > 1)
          Positioned(
            bottom: 14,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.length,
                (index) => HomeDot(isActive: _currentIndex == index),
              ),
            ),
          ),
      ],
    );
  }
}
