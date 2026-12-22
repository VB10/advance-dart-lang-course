/// Ürün sayfası: API'den gelen etiketler çip olarak görünür.
final class ProductTags {
  // Olumsuz: cast burada hiçbir şeyi kontrol etmez → null, çipler çizilirken hata atar.
  List<String> labelsWrong(List<Object?> json) => json.cast<String>();

  // Olumlu: whereType yalnız String olanları alır, null atlanır.
  List<String> labels(List<Object?> json) => json.whereType<String>().toList();
}
