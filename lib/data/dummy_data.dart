import 'package:flutter/material.dart';

import '../models/action_item.dart';
import '../models/menu_item_data.dart';
import '../models/reward_voucher.dart';
import '../models/transaction_item.dart';

const String kDisplayName = 'A D K';
const String kMaskedPhone = '915****343';

const List<TransactionItem> homeTransactions = [
  TransactionItem(
    title: 'Transfer to ISA YUSUF',
    subtitle: 'Apr 13th, 06:57:54',
    amount: '-₦1,800.00',
    status: 'Successful',
    icon: Icons.account_balance_outlined,
  ),
  TransactionItem(
    title: 'Transfer to POS Transfer - MAMMAN HAS...',
    subtitle: 'Apr 13th, 06:55:57',
    amount: '-₦250.00',
    status: 'Successful',
    icon: Icons.arrow_upward_rounded,
  ),
];

const List<ActionItem> homeQuickActions = [
  ActionItem(title: 'To OPay', icon: Icons.chat_bubble_rounded),
  ActionItem(title: 'To Bank', icon: Icons.account_balance_rounded),
  ActionItem(title: 'Withdraw', icon: Icons.open_in_new_rounded),
];

const List<ActionItem> homeServices = [
  ActionItem(title: 'Electricity', icon: Icons.bolt_rounded),
  ActionItem(title: 'Airtime', icon: Icons.signal_cellular_alt_rounded),
  ActionItem(title: 'Data', icon: Icons.swap_vert_rounded, badge: 'Up to 6%'),
  ActionItem(title: 'Betting', icon: Icons.sports_esports_rounded),
  ActionItem(title: 'TV', icon: Icons.tv_rounded),
  ActionItem(title: 'Loan', icon: Icons.monetization_on_outlined, badge: 'Hot'),
  ActionItem(title: 'Check-In', icon: Icons.event_note_rounded),
  ActionItem(title: 'More', icon: Icons.more_horiz_rounded),
];

const List<ActionItem> rewardCategories = [
  ActionItem(title: 'Friday Bonus', icon: Icons.receipt_long_rounded),
  ActionItem(title: 'Refer Friends', icon: Icons.favorite_rounded),
  ActionItem(title: 'Voucher Pack', icon: Icons.percent_rounded),
  ActionItem(title: 'Play4aChild', icon: Icons.star_rounded),
];

const List<RewardVoucher> hotVouchers = [
  RewardVoucher(
    title: 'Betting Voucher',
    value: '₦30',
    availableText: '#300 available',
  ),
  RewardVoucher(
    title: 'Bangbet ₦100 off',
    value: '₦100',
    availableText: '#500 available',
  ),
];

const List<MenuItemData> dailyBonusItems = [
  MenuItemData(
    title: 'Glo Airtime',
    subtitle: 'Buy Airtime and get up to 6% Cashback',
    icon: Icons.sim_card_download_rounded,
  ),
  MenuItemData(
    title: '9 Mobile Airtime',
    subtitle: 'Buy Airtime and get up to 5% Cashback',
    icon: Icons.sim_card_download_rounded,
  ),
  MenuItemData(
    title: 'MTN/Airtel Airtime',
    subtitle: 'Buy Airtime and get up to 3.5% Cashback',
    icon: Icons.sim_card_download_rounded,
  ),
];

const List<ActionItem> financeTools = [
  ActionItem(title: 'OWealth', icon: Icons.waves_rounded),
  ActionItem(title: 'Targets', icon: Icons.gps_fixed_rounded, badge: 'Hot'),
  ActionItem(title: 'SafeBox', icon: Icons.savings_rounded),
  ActionItem(title: 'Fixed', icon: Icons.shopping_bag_outlined),
  ActionItem(title: 'Spend & Save', icon: Icons.account_balance_wallet_outlined),
];

const List<MenuItemData> cardBenefits = [
  MenuItemData(
    title: 'Instant Access',
    subtitle: 'Use it instantly after quick application',
    icon: Icons.flash_on_rounded,
  ),
  MenuItemData(
    title: 'Accepted at 40,000+ Online Merchants',
    subtitle: 'Including GooglePlay, Netflix, Glovo, Shein and more',
    icon: Icons.public_rounded,
  ),
  MenuItemData(
    title: 'Self-managed Transactions',
    subtitle: 'Unique Merchant Control, Unlimited Convenience',
    icon: Icons.storefront_rounded,
  ),
  MenuItemData(
    title: 'NO maintenance fee',
    subtitle: 'Free and switch your favorite card design anytime',
    icon: Icons.palette_outlined,
  ),
  MenuItemData(
    title: 'Safe & Secure',
    subtitle: 'CBN licensed, NDIC insured',
    icon: Icons.verified_user_rounded,
  ),
];

const List<MenuItemData> primaryProfileItems = [
  MenuItemData(
    title: 'Transaction History',
    subtitle: '',
    icon: Icons.receipt_long_rounded,
  ),
  MenuItemData(
    title: 'Account Limits',
    subtitle: 'View your transaction limits',
    icon: Icons.speed_rounded,
  ),
  MenuItemData(
    title: 'Bank Card/Account',
    subtitle: 'Add payment option',
    icon: Icons.credit_card_rounded,
  ),
  MenuItemData(
    title: 'My BizPayment',
    subtitle: 'Receive payment for business',
    icon: Icons.store_rounded,
    badge: 'Fast TFR',
  ),
  MenuItemData(
    title: 'OJunior',
    subtitle: 'Create an account for your child/ward',
    icon: Icons.groups_rounded,
    badge: 'New',
  ),
  MenuItemData(
    title: 'EaseMoni+',
    subtitle: 'Buy Now Pay Later',
    icon: Icons.account_balance_wallet_rounded,
    badge: 'Enjoy ₦0',
  ),
];

const List<MenuItemData> secondaryProfileItems = [
  MenuItemData(
    title: 'Security Center',
    subtitle: 'Protect your funds',
    icon: Icons.shield_rounded,
  ),
  MenuItemData(
    title: 'Customer Service Center',
    subtitle: '',
    icon: Icons.support_agent_rounded,
  ),
  MenuItemData(
    title: 'Invitation',
    subtitle: '',
    icon: Icons.person_add_alt_1_rounded,
  ),
];

const List<MenuItemData> profileSettingsGeneralItems = [
  MenuItemData(
    title: 'My Profile',
    subtitle: '',
    icon: Icons.person_outline_rounded,
  ),
  MenuItemData(
    title: 'Payment Settings',
    subtitle: '',
    icon: Icons.lock_outline_rounded,
  ),
  MenuItemData(
    title: 'Login Settings',
    subtitle: '',
    icon: Icons.vpn_key_outlined,
  ),
  MenuItemData(
    title: 'Saving Settings',
    subtitle: '',
    icon: Icons.savings_rounded,
  ),
  MenuItemData(
    title: 'Homepage Settings',
    subtitle: '',
    icon: Icons.home_outlined,
  ),
  MenuItemData(
    title: 'Security Questions',
    subtitle: '',
    icon: Icons.help_outline_rounded,
    badge: 'Not Set',
  ),
  MenuItemData(
    title: 'SMS Alert Settings',
    subtitle: '',
    icon: Icons.message_outlined,
  ),
  MenuItemData(
    title: 'Access to Clipboard',
    subtitle: '',
    icon: Icons.content_copy_outlined,
  ),
  MenuItemData(
    title: 'Themes',
    subtitle: '',
    icon: Icons.palette_outlined,
  ),
];

const List<MenuItemData> profileSettingsSupportItems = [
  MenuItemData(
    title: 'Security Center',
    subtitle: '',
    icon: Icons.shield_rounded,
  ),
  MenuItemData(
    title: 'Feedback and Suggestions',
    subtitle: '',
    icon: Icons.feedback_outlined,
  ),
  MenuItemData(
    title: 'Close Account',
    subtitle: '',
    icon: Icons.power_settings_new_rounded,
  ),
  MenuItemData(
    title: 'About',
    subtitle: '',
    icon: Icons.info_outline_rounded,
  ),
];
