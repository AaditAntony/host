import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const _NavBar(),
            const _HeroSection(),
            const _StatsSection(),
            const _FeaturesSection(),
            const _PricingSection(),
            const _Footer(),
          ],
        ),
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar();

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 120 : 24,
        vertical: 24,
      ),
      color: Colors.white.withOpacity(0.8),
      child: Row(
        children: [
          Text(
            'EtherHost',
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          if (isDesktop) ...[
            _navItem('Home'),
            _navItem('Features'),
            _navItem('Pricing'),
            _navItem('Contact'),
            const SizedBox(width: 24),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              ),
              child: const Text('Get Started'),
            ),
          ] else
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {},
            ),
        ],
      ),
    );
  }

  Widget _navItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppTheme.textHeaderColor,
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 120 : 24,
        vertical: isDesktop ? 100 : 60,
      ),
      child: Flex(
        direction: isDesktop ? Axis.horizontal : Axis.vertical,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: isDesktop ? 1 : 0,
            child: Column(
              crossAxisAlignment:
                  isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    '✨ Next-Gen Web Hosting',
                    style: GoogleFonts.outfit(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),
                const SizedBox(height: 24),
                Text(
                  'Deploy Faster,\nScale Further.',
                  textAlign: isDesktop ? TextAlign.left : TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge,
                ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                const SizedBox(height: 24),
                Text(
                  'Experience lightning-fast edge hosting with a global CDN, automated SSL, and 99.9% uptime guaranteed. Built for developers by developers.',
                  textAlign: isDesktop ? TextAlign.left : TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment:
                      isDesktop ? MainAxisAlignment.start : MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Start Free Trial'),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: () {},
                      child: Row(
                        children: [
                          const Text('View Documentation'),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 600.ms),
              ],
            ),
          ),
          if (isDesktop) const SizedBox(width: 60),
          if (!isDesktop) const SizedBox(height: 60),
          Expanded(
            flex: isDesktop ? 1 : 0,
            child: Container(
              height: isDesktop ? 500 : 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.1),
                    AppTheme.accentColor.withOpacity(0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.05),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.cloud_queue_rounded,
                  size: isDesktop ? 200 : 120,
                  color: AppTheme.primaryColor,
                ),
              ),
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .moveY(begin: -20, end: 20, duration: 3.seconds, curve: Curves.easeInOut),
          ),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 120 : 24,
        vertical: 60,
      ),
      child: Wrap(
        spacing: 40,
        runSpacing: 40,
        alignment: WrapAlignment.center,
        children: [
          _statItem('99.9%', 'Server Uptime'),
          _statItem('150+', 'Global Edge Points'),
          _statItem('25ms', 'Avg. Latency'),
          _statItem('120k+', 'Developers Trust Us'),
        ],
      ).animate().fadeIn(delay: 800.ms),
    );
  }

  Widget _statItem(String val, String label) {
    return Column(
      children: [
        Text(
          val,
          style: GoogleFonts.outfit(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppTheme.textBodyColor.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}

class _FeaturesSection extends StatelessWidget {
  const _FeaturesSection();

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 120 : 24,
        vertical: 100,
      ),
      color: Colors.white,
      child: Column(
        children: [
          Text(
            'Everything You Need to Ship',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'A complete set of tools to deploy, manage, and scale your web projects.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 80),
          GridView.count(
            crossAxisCount: isDesktop ? 3 : 1,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 32,
            crossAxisSpacing: 32,
            childAspectRatio: 1.2,
            children: [
              _featureCard(
                Icons.bolt_rounded,
                'Lightning Speed',
                'Global CDN ensures your content is served with minimal latency anywhere in the world.',
              ),
              _featureCard(
                Icons.security_rounded,
                'Bulletproof Security',
                'Advanced DDoS protection, automated SSL, and weekly backups included by default.',
              ),
              _featureCard(
                Icons.auto_awesome_rounded,
                'Easy Deployment',
                'Connect your GitHub or GitLab repo and deploy with a single push to main.',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureCard(IconData icon, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textHeaderColor,
            ),
          ),
          const SizedBox(height: 12),
          Text(desc),
        ],
      ),
    ).animate().scale(delay: 200.ms, curve: Curves.easeOut);
  }
}

class _PricingSection extends StatelessWidget {
  const _PricingSection();

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 120 : 24,
        vertical: 100,
      ),
      child: Column(
        children: [
          Text(
            'Simple, Transparent Pricing',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          Wrap(
            spacing: 32,
            runSpacing: 32,
            alignment: WrapAlignment.center,
            children: [
              _pricingCard('Hobby', '\$0', 'Free forever', [
                '1 Domain',
                '10GB Bandwidth',
                'Community Support',
              ], false),
              _pricingCard('Pro', '\$12', 'Billed monthly', [
                'Unlimited Domains',
                '500GB Bandwidth',
                'Priority Support',
                'Custom SSL',
              ], true),
              _pricingCard('Enterprise', '\$49', 'Custom solution', [
                'Unlimited Bandwidth',
                '24/7 Expert Support',
                'SLA Guarantee',
                'Custom Infrastructure',
              ], false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pricingCard(
      String title, String price, String sub, List<String> perks, bool recommended) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: recommended ? AppTheme.primaryColor : Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: recommended ? Colors.white : AppTheme.textHeaderColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: GoogleFonts.outfit(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: recommended ? Colors.white : AppTheme.textHeaderColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10, left: 4),
                child: Text(
                  '/mo',
                  style: GoogleFonts.outfit(
                    color: recommended
                        ? Colors.white.withOpacity(0.7)
                        : AppTheme.textBodyColor,
                  ),
                ),
              ),
            ],
          ),
          Text(
            sub,
            style: GoogleFonts.outfit(
              color: recommended
                  ? Colors.white.withOpacity(0.7)
                  : AppTheme.textBodyColor,
            ),
          ),
          const SizedBox(height: 40),
          ...perks.map((perk) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 20,
                      color: recommended
                          ? Colors.white
                          : AppTheme.primaryColor,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      perk,
                      style: GoogleFonts.outfit(
                        color: recommended
                            ? Colors.white
                            : AppTheme.textHeaderColor,
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: recommended ? Colors.white : AppTheme.primaryColor,
                foregroundColor: recommended ? AppTheme.primaryColor : Colors.white,
              ),
              child: const Text('Choose Plan'),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60),
      color: Colors.white,
      child: Column(
        children: [
          Text(
            'EtherHost',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          const Text('© 2026 EtherHost Inc. All rights reserved.'),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _footerLink('Privacy Policy'),
              _footerLink('Terms of Service'),
              _footerLink('Cookie Policy'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerLink(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
    );
  }
}
