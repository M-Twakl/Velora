part of '../home_nav/screens/home/home_view.dart';

class AllProducts extends StatelessWidget {
  const AllProducts({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => DetailsScreen(product: products[index]),
              ),
            ),
            child: SizedBox(
              height: 200,
              width: 180,
              child: ProductItem(product: products[index]),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) =>
            SizedBox(width: 15),
        itemCount: products.length,
      ),
    );
  }
}
