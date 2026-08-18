import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import '../../../../generated/locale_keys.g.dart';

class WalletBalanceCard extends StatelessWidget {
  final double balance;

  const WalletBalanceCard({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.colors.tertiary.withOpacity(.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: FittedBox(
        child: Row(
          spacing: 2,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.account_balance_wallet_outlined,
              size: context.widthPct(.05),
              color: context.colors.onSurface,
            ),
            context.verticalSpace(8),
            Text(
              LocaleKeys.drawer_walletBalance.tr(
                args: [balance.toStringAsFixed(2)],
              ),
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
