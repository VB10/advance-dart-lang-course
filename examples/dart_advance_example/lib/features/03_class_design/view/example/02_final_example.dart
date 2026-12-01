part of '../class_design_view.dart';

final class _FinalExample {
  TopicExample build() {
    final first = InvoiceItem('Kalem', 2, 500);
    final second = InvoiceItem('Kalem', 2, 500);
    return TopicExample(
      title: 'final + ==: aynı kalem iki satır göründü',
      negative: _InvoiceItemsPreview(merged: first.sameAsWrong(second)),
      positive: _InvoiceItemsPreview(merged: first.sameAs(second)),
    );
  }
}

final class _InvoiceItemsPreview extends StatelessWidget {
  const _InvoiceItemsPreview({required this.merged});

  final bool merged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const row = ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(Icons.receipt_long),
      title: Text('Kalem · 2 × 5,00 ₺'),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        row,
        if (!merged) row,
        Text(
          merged ? 'Aynı kalem tek satırda' : 'Aynı kalem 2 satır: toplam çift',
          style: TextStyle(color: merged ? colors.primary : colors.error),
        ),
      ],
    );
  }
}
