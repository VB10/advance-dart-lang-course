// Düzelt: /dartadvance Projemde sort karşılaştırıcısında çıkarma (a - b), toInt ya da round
//    kullanan yerleri ve kaynağı yerinde sıralayan sort çağrılarını bul. sortedBy / compareTo
//    ile düzelt, birbirine yakın değerlerle test yaz.
// Üret: /dartadvance Bana ürün listesini puana göre yüksekten düşüğe sıralayan, kaynak listeyi
//    değiştirmeyen bir sınıf yaz.
import 'package:collection/collection.dart';

/// A product with its average review score.
final class Product {
  const Product(this.name, this.rating);

  final String name;
  final double rating;
}

/// "En yüksek puan" sort on the product list.
final class RatingSort {
  // ✗ toInt turns 4.9 - 4.5 into 0: two ratings count as equal, the order is wrong.
  List<Product> highestWrong(List<Product> products) =>
      [...products]..sort((a, b) => (b.rating - a.rating).toInt());

  List<Product> highest(List<Product> products) =>
      products.sortedBy<num>((product) => -product.rating); // source untouched
}
