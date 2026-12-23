part of '../collection_view.dart';

final class _ProductTagsExample {
  TopicExample build() {
    const json = <Object?>['Yeni', null, 'İndirim'];
    final tags = ProductTags();
    List<String>? wrongLabels;
    String? error;
    try {
      wrongLabels = [for (final label in tags.labelsWrong(json)) label];
    } on TypeError catch (e) {
      error = '$e';
    }
    return TopicExample(
      title: 'Etiketlerde null: cast değil whereType',
      negative: _ProductTagsPreview(labels: wrongLabels, error: error),
      positive: _ProductTagsPreview(labels: tags.labels(json)),
    );
  }
}

final class _ProductTagsPreview extends StatelessWidget {
  const _ProductTagsPreview({this.labels, this.error});

  final List<String>? labels;
  final String? error;

  @override
  Widget build(BuildContext context) {
    if (error case final error?) {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          Icons.error_outline,
          color: Theme.of(context).colorScheme.error,
        ),
        title: const Text('Ürün sayfası açılamadı'),
        subtitle: Text('TypeError: $error'),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.coffee_outlined),
          title: Text('Termos'),
        ),
        Wrap(
          spacing: CollectionView._gap,
          children: [
            for (final label in labels ?? const <String>[])
              Chip(label: Text(label)),
          ],
        ),
      ],
    );
  }
}
