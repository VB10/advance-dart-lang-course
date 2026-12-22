import 'package:collection/collection.dart';

/// "En yüksek puan" sıralaması.
final class Product {
  const Product(this.name, this.rating);

  final String name;
  final double rating;
}

final class RatingSort {
  // Olumsuz: fark toInt ile int'e çevrilir; 4,9 ile 4,5 arası 0 olur → eşit sayılır, sıra bozuk.
  List<Product> highestWrong(List<Product> products) =>
      [...products]..sort((a, b) => (b.rating - a.rating).toInt());

  // Olumlu: sortedBy anahtarı compareTo ile karşılaştırır, kaynağa dokunmaz.
  List<Product> highest(List<Product> products) =>
      products.sortedBy<num>((product) => -product.rating);
}
