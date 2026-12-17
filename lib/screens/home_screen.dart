import 'package:flutter/material.dart';

import '../generated/tokens/app_colors.g.dart';
import '../generated/tokens/app_typography.g.dart';
import '../l10n/app_localizations.dart';
import '../notifiers/theme_controller.dart';
import '../widgets/app_shared.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<AppColorsExtension>()!;
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: c.appBg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          children: [
            _buildHeader(c, l10n, isDark),
            const SizedBox(height: 20),
            _buildBalanceCard(c, l10n, isDark),
            const SizedBox(height: 20),
            _buildQuickActions(c, l10n),
            const SizedBox(height: 24),
            _buildTransactionsHeader(c, l10n),
            const SizedBox(height: 12),
            _buildTransactionsList(c, l10n),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (i) => setState(() => _navIndex = i),
        backgroundColor: c.appSurface,
        indicatorColor: c.appSecondary,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.credit_card_outlined),
            label: l10n.navCards,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            label: l10n.navAnalytics,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    AppColorsExtension c,
    AppLocalizations l10n,
    bool isDark,
  ) {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: c.appPrimary,
          child: Text(
            l10n.ar,
            style: TextStyle(color: c.appOnPrimary, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.goodMorning,
                style: AppTypography.typographyLabel.copyWith(color: c.appTextVariant),
              ),
              Text(
                l10n.userName,
                style: AppTypography.typographyHeadline.copyWith(fontSize: 16, color: c.appText),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => appThemeMode.value = isDark ? ThemeMode.light : ThemeMode.dark,
          icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, color: c.appText),
        ),
        const LanguageToggleButton(),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: c.appSurface, shape: BoxShape.circle),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.notifications_none, color: c.appText, size: 22),
              Positioned(
                top: 10,
                right: 10,
                child: CircleAvatar(radius: 3.5, backgroundColor: c.appNegative),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceCard(
    AppColorsExtension c,
    AppLocalizations l10n,
    bool isDark,
  ) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [c.appCard, isDark ? c.colorPrimary20 : c.colorPrimary30],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -25,
            top: -25,
            child: CircleAvatar(radius: 65, backgroundColor: c.colorWhite.withValues(alpha: 0.08)),
          ),
          Positioned(
            right: 20,
            bottom: -35,
            child: CircleAvatar(radius: 45, backgroundColor: c.colorWhite.withValues(alpha: 0.06)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.totalBalance,
                  style: AppTypography.typographyLabel.copyWith(color: c.appOnCard.withValues(alpha: 0.85)),
                ),
                const SizedBox(height: 6),
                Text(
                  '₹1,24,580.50',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: c.appOnCard),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: c.colorPrimary90,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    l10n.balanceTrend,
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: c.colorPrimary20),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.savingsAccount,
                      style: AppTypography.typographyLabel.copyWith(color: c.appOnCard.withValues(alpha: 0.8)),
                    ),
                    Icon(Icons.credit_card_outlined, color: c.appOnCard.withValues(alpha: 0.85), size: 20),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(AppColorsExtension c, AppLocalizations l10n) {
    final actions = [
      (Icons.north_east, l10n.send),
      (Icons.south_west, l10n.request),
      (Icons.receipt_long_outlined, l10n.payBills),
      (Icons.grid_view_outlined, l10n.more),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions.map((a) {
        return Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: c.appSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: c.appOutline.withValues(alpha: 0.3)),
              ),
              child: Icon(a.$1, color: c.appText, size: 22),
            ),
            const SizedBox(height: 8),
            Text(a.$2, style: AppTypography.typographyLabel.copyWith(fontSize: 12, color: c.appText)),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildTransactionsHeader(AppColorsExtension c, AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l10n.recentTransactions,
          style: AppTypography.typographyHeadline.copyWith(fontSize: 16, color: c.appText),
        ),
        Text(l10n.seeAll, style: AppTypography.typographyLabel.copyWith(color: c.appPrimary)),
      ],
    );
  }

  Widget _buildTransactionsList(AppColorsExtension c, AppLocalizations l10n) {
    final transactions = [
      (Icons.shopping_bag_outlined, l10n.amazonShopping, l10n.todayTime, '-₹2,499.00', false),
      (Icons.arrow_downward, l10n.salaryCredit, l10n.dec1Time, '+₹85,000.00', true),
      (Icons.play_arrow_outlined, l10n.netflixSubscription, l10n.nov29Time, '-₹649.00', false),
      (Icons.bolt_outlined, l10n.electricityBill, l10n.nov27Time, '-₹1,820.00', false),
    ];

    return Container(
      decoration: BoxDecoration(
        color: c.appSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.appOutline.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          for (var i = 0; i < transactions.length; i++) ...[
            if (i > 0) Divider(height: 1, indent: 64, color: c.appOutline.withValues(alpha: 0.25)),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: c.appSecondary,
                child: Icon(transactions[i].$1, color: c.appOnSecondary, size: 20),
              ),
              title: Text(
                transactions[i].$2,
                style: AppTypography.typographyBody.copyWith(fontWeight: FontWeight.w500, color: c.appText),
              ),
              subtitle: Text(transactions[i].$3, style: TextStyle(fontSize: 12, color: c.appTextVariant)),
              trailing: Text(
                transactions[i].$4,
                style: AppTypography.typographyBody.copyWith(
                  fontWeight: FontWeight.w600,
                  color: transactions[i].$5 ? c.appPositive : c.appNegative,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
