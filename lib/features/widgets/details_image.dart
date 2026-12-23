import 'package:flutter/material.dart';
import 'package:iti_final_project/features/widgets/circle_button.dart';
import '../../core/helpers/app_colors.dart';


class DetailsImage extends StatefulWidget {
  const DetailsImage({super.key, required this.image});
  
  final String image;

  @override
  State<DetailsImage> createState() => _DetailsImageState();
}

class _DetailsImageState extends State<DetailsImage> {

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30)
          ),
          child: Container(
            height: 380,
            width: double.infinity,
            color: AppColors.greyShade200,
            child: Image.network(widget.image,fit: BoxFit.cover),
          ),
        ),
        SafeArea(
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleButton(
                    onTap:() => Navigator.of(context).pop(),
                      icon: Icons.arrow_back,
                  ),
                  CircleButton(
                    onTap: (){
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                    icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                    iconColor: isFavorite ? Colors.red : Colors.grey.shade400,
                  )
                ],
              ),
            )
        )
      ],
    );
  }
}
