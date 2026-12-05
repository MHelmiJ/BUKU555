import 'package:material_ui/material_ui.dart';

import 'currency_amount.dart';

class TransactionTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String description;
  final String category;
  final DateTime date;
  final int amountInCents;
  final bool isIncome;

  const TransactionTile({
    super.key,
    required this.icon,
    required this.description,
    required this.category,
    required this.date,
    required this.amountInCents,
    required this.isIncome,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '$category • $date',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          CurrencyAmount(
            amountInCents: amountInCents,
            prefix: isIncome ? '+' : '-',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isIncome ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
