import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../data/models/wallet_model.dart';

/// ============================================================
/// BalanceCardSwiper — Wallet Balances Carousel
/// ============================================================
/// Displays a swipeable list of wallet balances (YER, USD, SAR).
/// Matches `.balance-card` and `.dots-indicator` from the HTML CSS.
/// ============================================================

class BalanceCardSwiper extends StatefulWidget {
  final List<WalletModel> wallets;
  
  const BalanceCardSwiper({super.key, required this.wallets});

  @override
  State<BalanceCardSwiper> createState() => _BalanceCardSwiperState();
}

class _BalanceCardSwiperState extends State<BalanceCardSwiper> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isBalanceVisible = true;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _toggleBalanceVisibility() {
    setState(() {
      _isBalanceVisible = !_isBalanceVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Swiper
        SizedBox(
          height: 175, // Matches min-height: 130px + padding (24*2) exactly
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: widget.wallets.length,
            // A tiny viewport fraction to allow cards to have margin
            itemBuilder: (context, index) {
              return _buildBalanceCard(widget.wallets[index]);
            },
          ),
        ),

        // 2. Dots Indicator
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.wallets.length,
            (index) => _buildDot(isActive: index == _currentPage),
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceCard(WalletModel wallet) {
    String getLabel() {
      switch (wallet.currency) {
        case 'USD': return 'رصيدي دولار';
        case 'SAR': return 'رصيدي قطري/سعودي';
        case 'YER':
        default: return 'رصيدي ر.ي';
      }
    }
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFDE8D8),
            Color(0xFFFFD4BA),
            Color(0xFFFDE8D8),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Background Circle 1 (Top Left)
            Positioned(
              top: -54,
              left: -54,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8722A).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            
            // Background Circle 2 (Bottom Right)
            Positioned(
              bottom: -44,
              right: -44,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8722A).withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        getLabel(),
                        style: AppTextStyles.bodySM.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary.withOpacity(0.8),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          FontAwesomeIcons.wallet,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  
                  // Amount Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        _isBalanceVisible ? wallet.balance.toStringAsFixed(2) : '•••••••',
                        style: AppTextStyles.headingXL.copyWith(
                          fontSize: 32, // Override to match design 32px
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _toggleBalanceVisibility,
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Icon(
                            _isBalanceVisible ? FontAwesomeIcons.eye : FontAwesomeIcons.eyeSlash,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      height: 6,
      width: isActive ? 18 : 6,
      decoration: BoxDecoration(
        color: isActive ? AppColors.accent : AppColors.border,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
