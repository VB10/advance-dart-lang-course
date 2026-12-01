part of '../class_design_view.dart';

final class _MixinClassExample {
  TopicExample build() {
    final wrongHistory = PlaylistHistory()
      ..record('Şarkı eklendi')
      ..record('Başlık değişti');
    final history = PlaylistHistory()
      ..record('Şarkı eklendi')
      ..record('Başlık değişti');
    wrongHistory.entriesWrong.clear();
    var rejected = false;
    try {
      history.entries.clear();
    } on UnsupportedError {
      rejected = true;
    }
    return TopicExample(
      title: 'mixin class: geçmiş dışarıdan silindi',
      negative: _HistoryPreview(
        entries: wrongHistory.entriesWrong,
        note: 'Başka bir ekran clear() çağırdı',
      ),
      positive: _HistoryPreview(
        entries: history.entries,
        note: rejected ? 'clear() reddedildi, geçmiş korundu' : '',
      ),
    );
  }
}

final class _HistoryPreview extends StatelessWidget {
  const _HistoryPreview({required this.entries, required this.note});

  final List<String> entries;
  final String note;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Çalma listesi geçmişi',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        if (entries.isEmpty)
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.history_toggle_off),
            title: Text('Geçmiş boş'),
          ),
        for (final entry in entries)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.history),
            title: Text(entry),
          ),
        Text(
          note,
          style: TextStyle(
            color: entries.isEmpty ? colors.error : colors.primary,
          ),
        ),
      ],
    );
  }
}
