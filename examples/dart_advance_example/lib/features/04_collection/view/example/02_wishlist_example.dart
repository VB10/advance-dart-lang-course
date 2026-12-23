part of '../collection_view.dart';

final class _WishlistExample {
  TopicExample build() {
    const names = ['Kahve', 'Kupa', 'Termos'];
    final wishlist = WishlistSelection();
    final wrongItems = wishlist.itemsWrong(names);
    final items = wishlist.items(names);
    // Kullanıcı iki tarafta da Kupa'ya dokundu.
    wishlist
      ..select(wrongItems, 1)
      ..select(items, 1);
    return TopicExample(
      title: 'Seçim kayboluyor: map sonrası toList',
      negative: _WishlistPreview(items: wrongItems),
      positive: _WishlistPreview(items: items),
    );
  }
}

final class _WishlistPreview extends StatelessWidget {
  const _WishlistPreview({required this.items});

  final Iterable<WishlistItem> items;

  @override
  Widget build(BuildContext context) {
    final count = items.where((item) => item.selected).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: Text(item.name),
            value: item.selected,
            onChanged: (_) {},
          ),
        FilledButton(
          onPressed: count > 0 ? () {} : null,
          child: Text('Sepete taşı ($count)'),
        ),
      ],
    );
  }
}
