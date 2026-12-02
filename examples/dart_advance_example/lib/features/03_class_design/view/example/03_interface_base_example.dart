part of '../class_design_view.dart';

final class _InterfaceBaseExample {
  TopicExample build() {
    final wrongRepo = HandRolledOrderRepository();
    final repo = ApiOrderRepository();
    for (var i = 0; i < 3; i++) {
      wrongRepo.findCustomer('A1');
      repo.findCustomer('A1');
    }
    return TopicExample(
      title: 'base: elle yazılan sürüm önbelleği atladı',
      negative: _OrderDetailPreview(fetches: wrongRepo.fetches),
      positive: _OrderDetailPreview(fetches: repo.fetches),
    );
  }
}

final class _OrderDetailPreview extends StatelessWidget {
  const _OrderDetailPreview({required this.fetches});

  final int fetches;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.person),
          title: Text('Ayşe Yılmaz'),
          subtitle: Text('Sipariş #A1, 3 kez açıldı'),
        ),
        Chip(
          avatar: Icon(
            fetches > 1 ? Icons.cloud_sync : Icons.cloud_done,
            color: fetches > 1 ? colors.error : colors.primary,
          ),
          label: Text('$fetches API çağrısı'),
        ),
      ],
    );
  }
}
