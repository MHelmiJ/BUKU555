import 'package:material_ui/material_ui.dart';
import 'package:buku555/widgets/currency_amount.dart';

class SavingsSummaryStrip extends StatelessWidget {
  const SavingsSummaryStrip({
    super.key,
    required this.label,
    required this.amountInCents,
  });

  final String label;
  final int amountInCents;

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF008577);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F4F1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: Color(0xFFD3EEEA),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.payments,
              color: teal,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          CurrencyAmount(
            amountInCents: amountInCents,
            style: const TextStyle(
              color: Color(0xFF005B52),
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
