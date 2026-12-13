import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Linha de transação: foto do carro, nome e tipo; data e preço à direita.
class TransactionItem extends StatelessWidget {
  const TransactionItem({
    super.key,
    required this.photo,
    required this.name,
    required this.type,
    required this.date,
    required this.price,
  });

  final ImageProvider photo;
  final String name;
  final String type;
  final String date;
  final String price;

  static final nameStyle = AppTextStyles.body.bold.copyWith(
    color: AppColors.textPrimary,
  );
  static final secondaryStyle = AppTextStyles.caption.medium.copyWith(
    color: AppColors.textSecondary,
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSizes.transactionPaddingVertical,
      ),
      child: Row(
        children: [
          SizedBox(
            width: AppSizes.transactionPhotoWidth,
            child: Image(image: photo, fit: BoxFit.contain),
          ),
          const SizedBox(width: AppSizes.transactionPhotoGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: nameStyle),
                const SizedBox(height: AppSizes.transactionTextGap),
                Text(type, style: secondaryStyle),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(date, style: secondaryStyle),
              const SizedBox(height: AppSizes.transactionTextGap),
              Text(price, style: nameStyle),
            ],
          ),
        ],
      ),
    );
  }
}
