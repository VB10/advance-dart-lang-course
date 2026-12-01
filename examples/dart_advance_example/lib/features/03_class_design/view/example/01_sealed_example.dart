part of '../class_design_view.dart';

final class _SealedExample {
  TopicExample build() {
    final messages = PaymentMessages();
    const result = PaymentDeclined('Yetersiz bakiye');
    return TopicExample(
      title: 'sealed: reddedilen ödeme "Bilinmiyor" görünüyor',
      negative: _PaymentResultPreview(text: messages.textWrong(result)),
      positive: _PaymentResultPreview(text: messages.text(result)),
    );
  }
}

final class _PaymentResultPreview extends StatelessWidget {
  const _PaymentResultPreview({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final known = text != 'Bilinmiyor';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.credit_card),
          title: Text('•••• 4242'),
          subtitle: Text('Sipariş #1042'),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(
            known ? Icons.credit_card_off : Icons.help_outline,
            color: known ? colors.error : colors.outline,
          ),
          title: Text(text),
        ),
        if (known)
          const OutlinedButton(onPressed: null, child: Text('Tekrar dene')),
      ],
    );
  }
}
