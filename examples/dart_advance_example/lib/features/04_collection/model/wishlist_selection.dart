/// Favoriler ekranında işaretlenebilen satır.
final class WishlistItem {
  WishlistItem(this.name);

  final String name;
  bool selected = false;
}

/// Favoriler: ürünleri işaretle, sepete taşı.
final class WishlistSelection {
  // Olumsuz: map tembeldir, her okumada satırları yeniden kurar → işaret kaybolur.
  Iterable<WishlistItem> itemsWrong(List<String> names) =>
      names.map(WishlistItem.new);

  // Olumlu: toList satırları bir kez kurar, işaret aynı satırda kalır.
  List<WishlistItem> items(List<String> names) =>
      names.map(WishlistItem.new).toList();

  void select(Iterable<WishlistItem> items, int index) =>
      items.elementAt(index).selected = true;
}
