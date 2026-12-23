part of '../collection_view.dart';

final class _RatingSortExample {
  TopicExample build() {
    const products = [
      Product('Kupa', 4.5),
      Product('Termos', 4.9),
      Product('Defter', 3.2),
    ];
    final sort = RatingSort();
    return TopicExample(
      title: 'En yüksek puan: sortedBy',
      negative: _RatingSortPreview(products: sort.highestWrong(products)),
      positive: _RatingSortPreview(products: sort.highest(products)),
    );
  }
}

final class _RatingSortPreview extends StatelessWidget {
  const _RatingSortPreview({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Chip(
            avatar: Icon(Icons.arrow_downward, size: 16),
            label: Text('En yüksek puan'),
          ),
        ),
        for (final product in products)
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: Text(product.name),
            trailing: Text(
              '★ ${product.rating.toStringAsFixed(1).replaceAll('.', ',')}',
            ),
          ),
      ],
    );
  }
}
