import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/mp_widgets.dart';

class ScreenItem {
  final String title, route, group, subtitle;
  final IconData icon;
  final String kind;
  const ScreenItem(this.title, this.route, this.group, this.subtitle, this.icon, this.kind);
}

class ScreenCatalog {
  static const items = <ScreenItem>[
    ScreenItem('Splash Screen','/splash-preview','Getting started','A calm welcome to mindful scrolling.',Icons.psychology_rounded,'welcome'),
    ScreenItem('Track Reels','/onboarding-track','Getting started','Understand where your attention goes.',Icons.smart_display_rounded,'onboarding'),
    ScreenItem('Protect Brain Health','/onboarding-brain','Getting started','Build a healthier relationship with your screen.',Icons.favorite_rounded,'onboarding'),
    ScreenItem('Set Daily Limits','/onboarding-limits','Getting started','Choose a daily target that works for you.',Icons.flag_rounded,'onboarding'),
    ScreenItem('Login','/login','Authentication','Welcome back to your mindful space.',Icons.login_rounded,'auth'),
    ScreenItem('Create Account','/signup','Authentication','Start your MindPal journey.',Icons.person_add_alt_1_rounded,'auth'),
    ScreenItem('Forgot Password','/forgot-password','Authentication','We will help you get back in.',Icons.lock_reset_rounded,'auth'),
    ScreenItem('OTP Verification','/otp-verification','Authentication','Verify your email or phone number.',Icons.verified_user_rounded,'otp'),
    ScreenItem('Profile Setup','/profile-setup','Authentication','Personalise your MindPal profile.',Icons.account_circle_rounded,'profile-form'),
    ScreenItem('Permission Setup','/permission-setup','Authentication','Choose what MindPal can access.',Icons.security_rounded,'permissions'),
    ScreenItem('Home Dashboard','/home-dashboard','Dashboard','Your daily mindful scrolling overview.',Icons.home_rounded,'dashboard'),
    ScreenItem('Brain Health','/brain-health','Dashboard','A non-medical view of your digital habits.',Icons.psychology_alt_rounded,'brain'),
    ScreenItem('Reels Counter','/reels-counter','Dashboard','Your short-video activity at a glance.',Icons.smart_display_rounded,'counter'),
    ScreenItem('App-wise Usage','/app-wise-usage','Dashboard','Compare activity across supported apps.',Icons.apps_rounded,'apps'),
    ScreenItem('Daily Progress','/daily-progress','Dashboard','See how today is going.',Icons.track_changes_rounded,'progress'),
    ScreenItem('Weekly Statistics','/weekly-statistics','Dashboard','Your last seven days in perspective.',Icons.bar_chart_rounded,'chart'),
    ScreenItem('Monthly Statistics','/monthly-statistics','Dashboard','Monthly trends and patterns.',Icons.calendar_month_rounded,'chart'),
    ScreenItem('Usage History','/usage-history','Dashboard','Review your recent activity.',Icons.history_rounded,'history'),
    ScreenItem('Friends','/friends','Social','Stay accountable together.',Icons.people_alt_rounded,'friends'),
    ScreenItem('Add Friends','/add-friends','Social','Find people to share your progress with.',Icons.person_add_alt_rounded,'search'),
    ScreenItem('Invite Friends','/invite-friends','Social','Invite your circle to MindPal.',Icons.share_rounded,'invite'),
    ScreenItem('Scroll Battle','/scroll-battle','Social','A friendly challenge for mindful scrolling.',Icons.sports_martial_arts_rounded,'battle'),
    ScreenItem('Battle Result','/battle-result','Social','See how your challenge went.',Icons.emoji_events_rounded,'result'),
    ScreenItem('Leaderboard','/leaderboard','Social','Celebrate consistent habits.',Icons.leaderboard_rounded,'leaderboard'),
    ScreenItem('Friend Profile','/friend-profile','Social','A snapshot of a friend’s progress.',Icons.account_box_rounded,'friend-profile'),
    ScreenItem('Daily Limit Setup','/daily-limit-setup','Reels Control','Set a target for your daily scrolling.',Icons.flag_rounded,'limit'),
    ScreenItem('App Selection','/app-selection','Reels Control','Choose apps to include in your goals.',Icons.checklist_rounded,'app-select'),
    ScreenItem('Reels Blocker','/reels-blocker','Reels Control','Manage your mindful pause settings.',Icons.shield_rounded,'blocker'),
    ScreenItem('Limit Reached','/limit-reached','Reels Control','You reached the limit you set.',Icons.hourglass_bottom_rounded,'reached'),
    ScreenItem('Break Reminder','/break-reminder','Reels Control','Take a moment away from the feed.',Icons.self_improvement_rounded,'break'),
    ScreenItem('Focus Mode','/focus-mode','Reels Control','Protect time for what matters.',Icons.center_focus_strong_rounded,'focus'),
    ScreenItem('Blocker Settings','/blocker-settings','Reels Control','Fine-tune your pause preferences.',Icons.tune_rounded,'settings'),
    ScreenItem('User Profile','/user-profile','Profile & Settings','Your account and mindful milestones.',Icons.person_rounded,'profile'),
    ScreenItem('Edit Profile','/edit-profile','Profile & Settings','Keep your details up to date.',Icons.edit_rounded,'profile-form'),
    ScreenItem('Settings','/settings','Profile & Settings','Make MindPal work your way.',Icons.settings_rounded,'settings'),
    ScreenItem('Notification Settings','/notification-settings','Profile & Settings','Choose the reminders you receive.',Icons.notifications_rounded,'notifications'),
    ScreenItem('Privacy & Security','/privacy-security','Profile & Settings','Your data and permissions.',Icons.privacy_tip_rounded,'privacy'),
    ScreenItem('Change Password','/change-password','Profile & Settings','Update your account password.',Icons.lock_rounded,'password'),
    ScreenItem('Help & Support','/help-support','Profile & Settings','We are here if you need a hand.',Icons.support_agent_rounded,'support'),
    ScreenItem('FAQ','/faq','Profile & Settings','Answers to common questions.',Icons.quiz_rounded,'faq'),
    ScreenItem('About MindPal','/about-app','Profile & Settings','A little more about our mission.',Icons.info_outline_rounded,'about'),
    ScreenItem('Upgrade to Pro','/upgrade-pro','Premium','Unlock a deeper view of your habits.',Icons.workspace_premium_rounded,'pro'),
    ScreenItem('Subscription Plans','/subscription-plans','Premium','Choose a plan that fits your goals.',Icons.card_membership_rounded,'plans'),
    ScreenItem('Payment Success','/payment-success','Premium','Your plan is ready.',Icons.check_circle_rounded,'success'),
    ScreenItem('Restore Purchase','/restore-purchase','Premium','Restore a previous subscription.',Icons.restore_rounded,'restore'),
  ];
}

class CatalogScreen extends StatefulWidget {
  final ScreenItem item;
  const CatalogScreen({super.key, required this.item});
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool enabled = true;
  bool enabled2 = false;
  int selected = 0;
  double limit = 80;
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    name.dispose(); email.dispose(); password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: Get.back),
        actions: [IconButton(onPressed: () => Get.toNamed('/settings'), icon: const Icon(Icons.more_horiz_rounded))],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            Text(item.subtitle, style: const TextStyle(color: MP.muted, fontSize: 12)),
            const SizedBox(height: 18),
            _buildContent(item),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(ScreenItem item) {
    switch (item.kind) {
      case 'welcome': return _welcome();
      case 'onboarding': return _onboarding(item);
      case 'auth': return _auth(item);
      case 'otp': return _otp();
      case 'profile-form': return _profileForm(item);
      case 'permissions': return _permissions();
      case 'brain': return _brain();
      case 'counter': return _counter();
      case 'apps': return _apps();
      case 'progress': return _progress();
      case 'chart': return _chart(item);
      case 'history': return _history();
      case 'friends': return _friends();
      case 'search': return _search();
      case 'invite': return _invite();
      case 'battle': return _battle();
      case 'result': return _result();
      case 'leaderboard': return _leaderboard();
      case 'friend-profile': return _friendProfile();
      case 'limit': return _limit();
      case 'app-select': return _appSelect();
      case 'blocker': return _blocker();
      case 'reached': return _reached();
      case 'break': return _break();
      case 'focus': return _focus();
      case 'settings': return _settings();
      case 'profile': return _profile();
      case 'notifications': return _notifications();
      case 'privacy': return _privacy();
      case 'password': return _password();
      case 'support': return _support();
      case 'faq': return _faq();
      case 'about': return _about();
      case 'pro': return _pro();
      case 'plans': return _plans();
      case 'success': return _success();
      case 'restore': return _restore();
      case 'dashboard': return _dashboardLink();
      default: return _about();
    }
  }

  Widget _welcome() => Column(children: [
    const SizedBox(height: 35),
    _mascot(150),
    const SizedBox(height: 24),
    const Text('A little more mindful.\\nA lot more you.', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800, height: 1.25)),
    const SizedBox(height: 10),
    const Text('Take back your time, one scroll at a time.', textAlign: TextAlign.center,
      style: TextStyle(color: MP.muted, fontSize: 13)),
    const SizedBox(height: 30),
    PrimaryButton(label: 'Get started', onPressed: () => Get.toNamed('/onboarding-track')),
    TextButton(onPressed: () => Get.toNamed('/login'), child: const Text('I already have an account')),
  ]);

  Widget _onboarding(ScreenItem item) => Column(children: [
    const SizedBox(height: 24), _mascot(180), const SizedBox(height: 28),
    Text(item.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
    const SizedBox(height: 10),
    Text(item.subtitle, textAlign: TextAlign.center, style: const TextStyle(color: MP.muted)),
    const SizedBox(height: 25),
    MPCard(child: Column(children: const [
      _Bullet('Understand daily short-video habits', Icons.insights_rounded),
      _Bullet('Set a goal that feels achievable', Icons.flag_rounded),
      _Bullet('Celebrate progress, not perfection', Icons.auto_awesome_rounded),
    ])),
    const SizedBox(height: 24),
    PrimaryButton(label: item.route == '/onboarding-limits' ? 'Create my account' : 'Continue',
      onPressed: () => Get.toNamed(item.route == '/onboarding-track' ? '/onboarding-brain' :
        item.route == '/onboarding-brain' ? '/onboarding-limits' : '/signup')),
    TextButton(onPressed: () => Get.toNamed('/login'), child: const Text('Skip for now')),
  ]);

  Widget _auth(ScreenItem item) {
    final isLogin = item.route == '/login';
    final isForgot = item.route == '/forgot-password';
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _mascot(90), const SizedBox(height: 18),
      Text(isLogin ? 'Welcome back!' : isForgot ? 'Reset your password' : 'Create your account',
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      Text(isLogin ? 'Pick up where you left off.' : 'Your mindful journey starts here.',
        style: const TextStyle(color: MP.muted, fontSize: 12)),
      const SizedBox(height: 24),
      if (!isLogin && !isForgot) _field('Full name', 'Enter your name', controller: name),
      _field(isForgot ? 'Email address' : 'Email address', 'you@example.com', controller: email),
      if (!isForgot) _field('Password', 'Enter password', controller: password, obscure: true),
      if (isLogin) Align(alignment: Alignment.centerRight, child: TextButton(
        onPressed: () => Get.toNamed('/forgot-password'), child: const Text('Forgot password?'))),
      const SizedBox(height: 12),
      PrimaryButton(label: isLogin ? 'Login' : isForgot ? 'Send reset link' : 'Create account',
        onPressed: () => Get.toNamed(isForgot ? '/otp-verification' : isLogin ? '/home-dashboard' : '/profile-setup')),
      const SizedBox(height: 12),
      Center(child: TextButton(
        onPressed: () => Get.toNamed(isLogin ? '/signup' : '/login'),
        child: Text(isLogin ? 'New to MindPal? Create account' : 'Already have an account? Login'))),
      const SizedBox(height: 10),
      const Center(child: Text('By continuing, you agree to our Terms & Privacy Policy.',
        textAlign: TextAlign.center, style: TextStyle(color: MP.muted, fontSize: 10))),
    ]);
  }

  Widget _otp() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _mascot(100), const SizedBox(height: 20),
    const Text('Check your inbox', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
    const Text('Enter the 6-digit code we sent to your email.', style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 24),
    TextField(keyboardType: TextInputType.number, maxLength: 6, decoration: const InputDecoration(hintText: '•  •  •  •  •  •', counterText: '')),
    const SizedBox(height: 18),
    PrimaryButton(label: 'Verify code', onPressed: () => Get.toNamed('/profile-setup')),
    Center(child: TextButton(onPressed: () {}, child: const Text('Resend code'))),
  ]);

  Widget _profileForm(ScreenItem item) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Center(child: Stack(children: [
      const CircleAvatar(radius: 48, backgroundColor: MP.lavender, child: Icon(Icons.person_rounded, size: 48, color: MP.purple)),
      Positioned(right: 0, bottom: 0, child: CircleAvatar(radius: 16, backgroundColor: MP.purple,
        child: Icon(Icons.camera_alt_rounded, size: 15, color: Colors.white))),
    ])),
    const SizedBox(height: 24),
    _field('Full name', 'Your name', controller: name),
    _field('Email', 'you@example.com', controller: email),
    _field('Your daily goal', '80 reels'),
    const SizedBox(height: 12),
    PrimaryButton(label: 'Save profile', onPressed: () => Get.toNamed('/permission-setup')),
  ]);

  Widget _permissions() => Column(children: [
    _mascot(115), const SizedBox(height: 15),
    const Text('A few permissions help us work better', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('You stay in control. You can change access any time in settings.',
      textAlign: TextAlign.center, style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 20),
    _permissionTile('Usage access', 'Read app usage duration where supported.', Icons.query_stats_rounded),
    _permissionTile('Notifications', 'Receive gentle break reminders.', Icons.notifications_active_outlined),
    _permissionTile('Accessibility (optional)', 'Only needed for supported blocking actions.', Icons.accessibility_new_rounded),
    const SizedBox(height: 16),
    PrimaryButton(label: 'Continue to MindPal', onPressed: () => Get.offAllNamed('/')),
    const SizedBox(height: 8),
    const Text('Permissions are requested by the operating system when needed.', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 10, color: MP.muted)),
  ]);

  Widget _brain() => Column(children: [
    MPCard(color: MP.lavender, child: Column(children: [
      _mascot(145), const Text('Your balance score', style: TextStyle(color: MP.muted, fontSize: 12)),
      const Text('82 / 100', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: MP.purple)),
      const Pill('GOOD BALANCE', color: Color(0xFFDDF8E9)),
      const SizedBox(height: 12),
      const Text('Based on your sample usage pattern. This is a wellness indicator, not a medical assessment.',
        textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: MP.muted)),
    ])),
    const SizedBox(height: 16),
    const SectionTitle('Small wins for today'),
    _tip('Take a 5-minute screen break after 30 minutes.', Icons.coffee_rounded),
    _tip('Keep your phone away during meals.', Icons.restaurant_rounded),
    _tip('Try a no-scroll wind-down before bed.', Icons.nightlight_round),
    const SizedBox(height: 12),
    PrimaryButton(label: 'Set a mindful goal', onPressed: () => Get.toNamed('/daily-limit-setup')),
  ]);

  Widget _counter() => Column(children: [
    MPCard(color: MP.lavender, child: Column(children: const [
      Text('TODAY’S TOTAL', style: TextStyle(color: MP.muted, letterSpacing: 1, fontSize: 10, fontWeight: FontWeight.w700)),
      SizedBox(height: 8), Text('48', style: TextStyle(fontSize: 54, color: MP.purple, fontWeight: FontWeight.w800)),
      Text('short videos · demo value', style: TextStyle(color: MP.muted, fontSize: 11)),
    ])),
    const SizedBox(height: 16),
    _appLine('Instagram Reels', '24', Icons.camera_alt_rounded, .5),
    _appLine('YouTube Shorts', '16', Icons.play_circle_fill_rounded, .34),
    _appLine('Facebook Reels', '6', Icons.facebook_rounded, .13),
    _appLine('Snapchat Spotlight', '2', Icons.flash_on_rounded, .05),
    const SizedBox(height: 10),
    const Text('Counts shown here are illustrative. Platform APIs do not reliably expose individual video views.',
      style: TextStyle(fontSize: 10, color: MP.muted)),
  ]);

  Widget _apps() => Column(children: [
    _appLine('Instagram', '42 min · 24 reels', Icons.camera_alt_rounded, .78),
    _appLine('YouTube', '28 min · 16 shorts', Icons.play_circle_fill_rounded, .55),
    _appLine('Facebook', '12 min · 6 reels', Icons.facebook_rounded, .24),
    _appLine('Snapchat', '4 min · 2 spotlight', Icons.flash_on_rounded, .08),
    const SizedBox(height: 16),
    MPCard(child: const Text('App usage duration can be read on supported Android devices after Usage Access is granted. iOS and per-feed tracking have additional limitations.',
      style: TextStyle(fontSize: 11, color: MP.muted, height: 1.5))),
  ]);

  Widget _progress() => Column(children: [
    MPCard(child: Column(children: [
      const Text('60%', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: MP.purple)),
      const Text('of your daily target used', style: TextStyle(color: MP.muted, fontSize: 12)),
      const SizedBox(height: 16),
      const LinearProgressIndicator(value: .6, minHeight: 10, color: MP.purple, backgroundColor: MP.lavender),
    ])),
    const SizedBox(height: 16),
    const Row(children: [
      Expanded(child: MetricTile(title: 'Watched', value: '48', subtitle: 'Today', icon: Icons.play_arrow_rounded)),
      SizedBox(width: 10),
      Expanded(child: MetricTile(title: 'Remaining', value: '32', subtitle: 'To your goal', icon: Icons.flag_rounded)),
    ]),
    const SizedBox(height: 16),
    _tip('You are on track. Keep your next break intentional.', Icons.auto_awesome_rounded),
  ]);

  Widget _chart(ScreenItem item) => Column(children: [
    MPCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(item.route == '/monthly-statistics' ? 'This month' : 'This week',
        style: const TextStyle(fontSize: 13, color: MP.muted)),
      const Text('342 reels', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
      const Text('↓ 14% compared with previous period', style: TextStyle(fontSize: 10, color: MP.green)),
      const SizedBox(height: 20),
      SizedBox(height: 190, child: _simpleBars()),
    ])),
    const SizedBox(height: 16),
    const SectionTitle('Highlights'),
    _historyRow('Average daily usage', '49 reels', Icons.trending_down_rounded),
    _historyRow('Lowest scrolling day', 'Sunday', Icons.emoji_events_rounded),
    _historyRow('Most active app', 'Instagram', Icons.apps_rounded),
  ]);

  Widget _history() => Column(children: [
    _historyRow('Today · 10:30 AM', 'Instagram · 18 min', Icons.camera_alt_rounded),
    _historyRow('Today · 9:05 AM', 'YouTube · 12 min', Icons.play_circle_fill_rounded),
    _historyRow('Yesterday · 8:40 PM', 'Facebook · 9 min', Icons.facebook_rounded),
    _historyRow('Yesterday · 6:15 PM', 'Snapchat · 4 min', Icons.flash_on_rounded),
    const SizedBox(height: 14),
    const Text('Sample activity history for UI preview.', style: TextStyle(fontSize: 10, color: MP.muted)),
  ]);

  Widget _friends() => Column(children: [
    MPCard(color: MP.lavender, child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Better habits, together', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        Text('Invite friends and cheer each other on.', style: TextStyle(fontSize: 11, color: MP.muted)),
      ])),
      const Text('🤝', style: TextStyle(fontSize: 40)),
    ])),
    const SizedBox(height: 16),
    PrimaryButton(label: 'Add friends', icon: Icons.person_add_alt_1_rounded, onPressed: () => Get.toNamed('/add-friends')),
    const SizedBox(height: 10),
    _personRow('Priya Sharma', '72 score', 'PS'),
    _personRow('Rahul Verma', '68 score', 'RV'),
    _personRow('Neha Singh', '91 score', 'NS'),
  ]);

  Widget _search() => Column(children: [
    TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Search by name or username')),
    const SizedBox(height: 16),
    _personRow('Priya Sharma', '@priya_mindful', 'PS', action: 'Add'),
    _personRow('Rahul Verma', '@rahulv', 'RV', action: 'Add'),
    _personRow('Neha Singh', '@neha_s', 'NS', action: 'Add'),
  ]);

  Widget _invite() => Column(children: [
    _mascot(125),
    const Text('Mindful is better together', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('Invite your friends to build healthier digital habits.', textAlign: TextAlign.center,
      style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 22),
    MPCard(child: const Row(children: [
      Expanded(child: Text('mindpal.app/invite/AMAN24', style: TextStyle(fontWeight: FontWeight.w700))),
      Icon(Icons.copy_rounded, color: MP.purple),
    ])),
    const SizedBox(height: 16),
    PrimaryButton(label: 'Share invite link', icon: Icons.share_rounded, onPressed: () {}),
  ]);

  Widget _battle() => Column(children: [
    MPCard(color: MP.lavender, child: Column(children: [
      const Text('TODAY’S SCROLL BATTLE', style: TextStyle(fontSize: 10, color: MP.purple, fontWeight: FontWeight.w800, letterSpacing: .8)),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _battlePlayer('You', '48', '🧠')),
        const Text('VS', style: TextStyle(fontWeight: FontWeight.w900, color: MP.purple)),
        Expanded(child: _battlePlayer('Priya', '36', '🌸')),
      ]),
      const SizedBox(height: 12),
      const Pill('Less scrolling wins'),
    ])),
    const SizedBox(height: 18),
    PrimaryButton(label: 'Challenge a friend', onPressed: () => Get.toNamed('/friends')),
    const SizedBox(height: 10),
    _historyRow('Weekly mindful challenge', 'Ends in 2 days', Icons.timer_rounded),
  ]);

  Widget _result() => Column(children: [
    _mascot(145),
    const Text('You did it!', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
    const Text('You watched fewer short videos this round.', style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 18),
    MPCard(child: Row(children: [
      Expanded(child: _battlePlayer('You', '28', '🏆')),
      const Text('VS', style: TextStyle(color: MP.muted, fontWeight: FontWeight.w800)),
      Expanded(child: _battlePlayer('Priya', '42', '🌸')),
    ])),
    const SizedBox(height: 18),
    PrimaryButton(label: 'Share result', icon: Icons.share_rounded, onPressed: () {}),
    TextButton(onPressed: () => Get.toNamed('/scroll-battle'), child: const Text('Back to battles')),
  ]);

  Widget _leaderboard() => Column(children: [
    MPCard(color: MP.lavender, child: const Column(children: [
      Text('WEEKLY LEADERBOARD', style: TextStyle(color: MP.purple, fontSize: 10, fontWeight: FontWeight.w800)),
      SizedBox(height: 8), Text('Your circle is showing up!', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
    ])),
    const SizedBox(height: 14),
    _rank(1, 'Neha Singh', '92 mindful score', '👑'),
    _rank(2, 'You · Aman', '82 mindful score', '✨'),
    _rank(3, 'Priya Sharma', '76 mindful score', '🌸'),
    _rank(4, 'Rahul Verma', '68 mindful score', '💫'),
  ]);

  Widget _friendProfile() => Column(children: [
    const CircleAvatar(radius: 45, backgroundColor: MP.lavender, child: Text('PS', style: TextStyle(color: MP.purple, fontSize: 24, fontWeight: FontWeight.w800))),
    const SizedBox(height: 12),
    const Text('Priya Sharma', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
    const Text('@priya_mindful', style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 18),
    const Row(children: [
      Expanded(child: MetricTile(title: 'Mindful score', value: '76', subtitle: 'This week', icon: Icons.psychology_rounded)),
      SizedBox(width: 10),
      Expanded(child: MetricTile(title: 'Daily avg.', value: '42', subtitle: 'Reels', icon: Icons.smart_display_rounded)),
    ]),
    const SizedBox(height: 18),
    PrimaryButton(label: 'Start a battle', onPressed: () => Get.toNamed('/scroll-battle')),
  ]);

  Widget _limit() => Column(children: [
    MPCard(color: MP.lavender, child: Column(children: [
      const Text('YOUR DAILY REELS GOAL', style: TextStyle(fontSize: 10, color: MP.purple, fontWeight: FontWeight.w800)),
      Text('${limit.round()}', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: MP.purple)),
      Slider(value: limit, min: 10, max: 200, divisions: 19, activeColor: MP.purple,
        onChanged: (v) => setState(() => limit = v)),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
        Text('10 reels', style: TextStyle(fontSize: 10, color: MP.muted)),
        Text('200 reels', style: TextStyle(fontSize: 10, color: MP.muted)),
      ]),
    ])),
    const SizedBox(height: 16),
    _settingRow('Apply on weekdays', 'Use this goal Monday to Friday', true),
    _settingRow('Weekend goal', 'Set a separate weekend target', false),
    const SizedBox(height: 14),
    PrimaryButton(label: 'Save daily goal', onPressed: () => Get.back()),
  ]);

  Widget _appSelect() => Column(children: [
    const Text('Select the apps you want to include in your mindful scrolling goal.',
      style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 14),
    _checkApp('Instagram Reels', Icons.camera_alt_rounded, true),
    _checkApp('YouTube Shorts', Icons.play_circle_fill_rounded, true),
    _checkApp('Facebook Reels', Icons.facebook_rounded, true),
    _checkApp('Snapchat Spotlight', Icons.flash_on_rounded, false),
    const SizedBox(height: 14),
    PrimaryButton(label: 'Save app selection', onPressed: () => Get.back()),
  ]);

  Widget _blocker() => Column(children: [
    MPCard(color: MP.lavender, child: Column(children: [
      _mascot(105),
      const Text('Pause before you scroll', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
      const Text('A gentle nudge when you reach your limit.', style: TextStyle(color: MP.muted, fontSize: 11)),
      const SizedBox(height: 12),
      Switch(value: enabled, activeColor: MP.purple, onChanged: (v) => setState(() => enabled = v)),
      Text(enabled ? 'Mindful pause is ON' : 'Mindful pause is OFF',
        style: const TextStyle(color: MP.purple, fontWeight: FontWeight.w700)),
    ])),
    const SizedBox(height: 16),
    _settingRow('Allow a 5-minute extension', 'One temporary unlock per day', true),
    _settingRow('Show break reminder', 'Suggest a short screen break', true),
    _settingRow('Require a mindful pause', 'Show a pause before reopening', false),
    const SizedBox(height: 14),
    PrimaryButton(label: 'Blocker settings', onPressed: () => Get.toNamed('/blocker-settings')),
  ]);

  Widget _reached() => Column(children: [
    _mascot(145),
    const Text('You reached your limit', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('That is your cue to take a little pause. You can be proud of showing up for your goal.',
      textAlign: TextAlign.center, style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 20),
    MPCard(child: const Row(children: [
      Expanded(child: Text('Daily goal completed', style: TextStyle(fontWeight: FontWeight.w700))),
      Pill('80 / 80'),
    ])),
    const SizedBox(height: 16),
    PrimaryButton(label: 'Start a 5-minute break', onPressed: () => Get.toNamed('/break-reminder')),
    TextButton(onPressed: () => Get.toNamed('/focus-mode'), child: const Text('Start focus mode instead')),
  ]);

  Widget _break() => Column(children: [
    _mascot(140),
    const Text('Time for a mindful break', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('Look away from your screen, stretch, and take a few slow breaths.',
      textAlign: TextAlign.center, style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 20),
    MPCard(color: MP.lavender, child: const Column(children: [
      Text('05:00', style: TextStyle(fontSize: 42, color: MP.purple, fontWeight: FontWeight.w800)),
      Text('A little reset goes a long way.', style: TextStyle(color: MP.muted, fontSize: 11)),
    ])),
    const SizedBox(height: 16),
    PrimaryButton(label: 'I’m ready', onPressed: Get.back),
  ]);

  Widget _focus() => Column(children: [
    MPCard(color: MP.lavender, child: Column(children: [
      const Icon(Icons.center_focus_strong_rounded, color: MP.purple, size: 55),
      const SizedBox(height: 12),
      const Text('Focus on what matters', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      const Text('Create a quiet window for your priorities.', style: TextStyle(color: MP.muted, fontSize: 11)),
      const SizedBox(height: 12),
      const Text('25:00', style: TextStyle(fontSize: 42, color: MP.purple, fontWeight: FontWeight.w800)),
    ])),
    const SizedBox(height: 16),
    _settingRow('Pause social app nudges', 'Keep distractions out of sight', true),
    _settingRow('Enable focus notifications', 'Gentle focus session updates', true),
    const SizedBox(height: 14),
    PrimaryButton(label: 'Start focus session', onPressed: () => Get.snackbar('Focus mode', 'Demo session started')),
  ]);

  Widget _settings() => Column(children: [
    _navRow('Account settings', Icons.person_outline_rounded, '/user-profile'),
    _navRow('Notifications', Icons.notifications_none_rounded, '/notification-settings'),
    _navRow('Privacy & security', Icons.lock_outline_rounded, '/privacy-security'),
    _navRow('Daily limit & blocker', Icons.shield_outlined, '/blocker-settings'),
    _navRow('Upgrade to Pro', Icons.workspace_premium_rounded, '/upgrade-pro'),
    _navRow('Help & support', Icons.help_outline_rounded, '/help-support'),
    _navRow('About MindPal', Icons.info_outline_rounded, '/about-app'),
    const SizedBox(height: 14),
    OutlinedButton.icon(onPressed: () => Get.offAllNamed('/login'),
      icon: const Icon(Icons.logout_rounded), label: const Text('Log out'),
      style: OutlinedButton.styleFrom(foregroundColor: MP.red, minimumSize: const Size(double.infinity, 50))),
  ]);

  Widget _profile() => Column(children: [
    MPCard(child: Column(children: [
      const CircleAvatar(radius: 43, backgroundColor: MP.lavender, child: Icon(Icons.person_rounded, color: MP.purple, size: 45)),
      const SizedBox(height: 10),
      const Text('Aman Kumar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      const Text('aman@example.com', style: TextStyle(color: MP.muted, fontSize: 11)),
      const SizedBox(height: 12),
      const Pill('✦ MINDPAL PRO'),
      const SizedBox(height: 12),
      OutlinedButton(onPressed: () => Get.toNamed('/edit-profile'), child: const Text('Edit profile')),
    ])),
    const SizedBox(height: 16),
    const Row(children: [
      Expanded(child: MetricTile(title: 'Mindful days', value: '12', subtitle: 'This month', icon: Icons.calendar_today_rounded)),
      SizedBox(width: 10),
      Expanded(child: MetricTile(title: 'Best score', value: '94', subtitle: 'Personal best', icon: Icons.emoji_events_rounded)),
    ]),
    const SizedBox(height: 16),
    _navRow('Settings', Icons.settings_rounded, '/settings'),
  ]);

  Widget _notifications() => Column(children: [
    _settingRow('Daily summary', 'A quick recap every evening', true),
    _settingRow('Break reminders', 'Gentle prompts to take a pause', true),
    _settingRow('Goal progress', 'Updates when you reach milestones', true),
    _settingRow('Friend activity', 'Battle invites and results', false),
    _settingRow('Mindful tips', 'Occasional habit-building ideas', false),
    const SizedBox(height: 14),
    PrimaryButton(label: 'Save preferences', onPressed: () => Get.back()),
  ]);

  Widget _privacy() => Column(children: [
    MPCard(child: const Row(children: [
      Icon(Icons.shield_moon_rounded, color: MP.purple, size: 35),
      SizedBox(width: 12),
      Expanded(child: Text('Your habits belong to you. Review and manage access whenever you like.',
        style: TextStyle(fontSize: 12, height: 1.5))),
    ])),
    const SizedBox(height: 14),
    _navRow('App permissions', Icons.admin_panel_settings_rounded, '/permission-setup'),
    _settingRow('Private profile', 'Only friends can see your progress', true),
    _settingRow('Share anonymous usage insights', 'Help improve MindPal', false),
    _navRow('Change password', Icons.password_rounded, '/change-password'),
    _navRow('Data & privacy FAQ', Icons.question_answer_rounded, '/faq'),
  ]);

  Widget _password() => Column(children: [
    _field('Current password', 'Enter current password', obscure: true),
    _field('New password', 'At least 8 characters', obscure: true),
    _field('Confirm password', 'Re-enter new password', obscure: true),
    const SizedBox(height: 12),
    PrimaryButton(label: 'Update password', onPressed: () => Get.snackbar('Password', 'Demo form submitted')),
  ]);

  Widget _support() => Column(children: [
    MPCard(color: MP.lavender, child: const Row(children: [
      Icon(Icons.support_agent_rounded, color: MP.purple, size: 42),
      SizedBox(width: 12),
      Expanded(child: Text('Need a hand?\\nOur support team is here to help.',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700))),
    ])),
    const SizedBox(height: 16),
    _navRow('Frequently asked questions', Icons.quiz_rounded, '/faq'),
    _historyRow('Email support', 'support@mindpal.app', Icons.email_outlined),
    _historyRow('Help centre', 'Browse helpful guides', Icons.menu_book_rounded),
    const SizedBox(height: 14),
    PrimaryButton(label: 'Send a message', onPressed: () => Get.snackbar('Support', 'Support form coming in backend phase')),
  ]);

  Widget _faq() => Column(children: [
    _faqTile('What does MindPal track?', 'Supported Android devices can provide app usage duration. Individual Reels or Shorts counts are not reliably available through public APIs.'),
    _faqTile('Is the brain score medical advice?', 'No. It is a simple wellness indicator based on app usage patterns, not a medical diagnosis.'),
    _faqTile('Can I change my daily goal?', 'Yes. Open Daily Limit Setup to adjust your target.'),
    _faqTile('Can I use MindPal on iPhone?', 'The UI supports iOS, but iOS Screen Time data access has platform-specific entitlements and restrictions.'),
    _faqTile('How do I pause blocking?', 'You can manage supported pause options in Blocker Settings.'),
  ]);

  Widget _about() => Column(children: [
    _mascot(125),
    const Text('MindPal', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
    const Text('Make room for real life.', style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 18),
    MPCard(child: const Text('MindPal helps you become more intentional with short-form video habits through usage insights, personal goals and friendly accountability.\\n\\nVersion 1.0.0 · UI preview',
      textAlign: TextAlign.center, style: TextStyle(fontSize: 12, height: 1.6))),
    const SizedBox(height: 12),
    _historyRow('Terms of service', 'Read MindPal terms', Icons.description_outlined),
    _historyRow('Privacy policy', 'How data is handled', Icons.privacy_tip_outlined),
  ]);

  Widget _pro() => Column(children: [
    MPCard(color: const Color(0xFF25134F), child: Column(children: [
      const Pill('✦ MINDPAL PRO', color: Color(0xFFE9DFFF)),
      const SizedBox(height: 14),
      const Text('Your habits,\\nwith more insight.', textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w800, height: 1.2)),
      const SizedBox(height: 8),
      const Text('Make every small change count.', style: TextStyle(color: Colors.white70, fontSize: 11)),
      const SizedBox(height: 12),
      const Text('✨', style: TextStyle(fontSize: 54)),
    ])),
    const SizedBox(height: 16),
    _feature('Advanced analytics', 'Explore detailed weekly and monthly trends', Icons.insights_rounded),
    _feature('Custom limits', 'Build goals around your routine', Icons.tune_rounded),
    _feature('Deeper insights', 'More ways to understand your habits', Icons.psychology_rounded),
    _feature('Premium themes', 'Make your mindful space yours', Icons.palette_rounded),
    const SizedBox(height: 16),
    PrimaryButton(label: 'Explore plans', onPressed: () => Get.toNamed('/subscription-plans')),
    const SizedBox(height: 8),
    const Text('Subscription options and prices are illustrative until store billing is connected.',
      textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: MP.muted)),
  ]);

  Widget _plans() => Column(children: [
    _planCard('Monthly', '₹199', 'Billed monthly', false),
    const SizedBox(height: 12),
    _planCard('Yearly', '₹1,499', 'Save 37% · billed yearly', true),
    const SizedBox(height: 16),
    PrimaryButton(label: 'Continue with yearly', onPressed: () => Get.toNamed('/payment-success')),
    TextButton(onPressed: () => Get.toNamed('/restore-purchase'), child: const Text('Restore purchases')),
    const Text('Prices are sample UI values. Actual pricing must come from Google Play / App Store.',
      textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: MP.muted)),
  ]);

  Widget _success() => Column(children: [
    const SizedBox(height: 30),
    Container(width: 110, height: 110, decoration: const BoxDecoration(color: Color(0xFFDDF8E9), shape: BoxShape.circle),
      child: const Icon(Icons.check_rounded, color: MP.green, size: 65)),
    const SizedBox(height: 24),
    const Text('You’re all set!', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
    const Text('Welcome to MindPal Pro.', style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 22),
    PrimaryButton(label: 'Go to dashboard', onPressed: () => Get.offAllNamed('/')),
  ]);

  Widget _restore() => Column(children: [
    _mascot(110),
    const Text('Restore your purchase', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('Use the same Apple or Google account used for your original subscription.',
      textAlign: TextAlign.center, style: TextStyle(color: MP.muted, fontSize: 12)),
    const SizedBox(height: 20),
    PrimaryButton(label: 'Restore purchases', icon: Icons.restore_rounded,
      onPressed: () => Get.snackbar('Restore purchase', 'Store billing is not connected in this UI preview')),
  ]);

  Widget _dashboardLink() => Column(children: [
    const Text('Your mindful scrolling overview is ready.', style: TextStyle(color: MP.muted)),
    const SizedBox(height: 18),
    PrimaryButton(label: 'Back to home', onPressed: () => Get.offAllNamed('/')),
  ]);

  Widget _field(String label, String hint, {TextEditingController? controller, bool obscure = false}) =>
    Padding(padding: const EdgeInsets.only(bottom: 14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      const SizedBox(height: 7),
      TextField(controller: controller, obscureText: obscure, decoration: InputDecoration(hintText: hint)),
    ]));

  Widget _mascot(double size) => Center(child: Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: const RadialGradient(colors: [Color(0xFFE6D9FF), Color(0xFFF5F0FF)]),
      boxShadow: [BoxShadow(color: MP.purple.withOpacity(.10), blurRadius: 24, spreadRadius: 2)],
    ),
    child: Center(child: Text('🧠', style: TextStyle(fontSize: size * .53))),
  ));

  Widget _permissionTile(String title, String subtitle, IconData icon) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Row(children: [
      Icon(icon, color: MP.purple, size: 25), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
        Text(subtitle, style: const TextStyle(color: MP.muted, fontSize: 10)),
      ])),
      const Icon(Icons.chevron_right_rounded, color: MP.muted),
    ])),
  );

  Widget _tip(String text, IconData icon) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Row(children: [
      Container(width: 36, height: 36, decoration: BoxDecoration(color: MP.lavender, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: MP.purple, size: 19)),
      const SizedBox(width: 11), Expanded(child: Text(text, style: const TextStyle(fontSize: 11, height: 1.4))),
    ])),
  );

  Widget _appLine(String title, String value, IconData icon, double progress) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Column(children: [
      Row(children: [
        Icon(icon, color: MP.purple, size: 21), const SizedBox(width: 10),
        Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
        Text(value, style: const TextStyle(fontSize: 11, color: MP.muted, fontWeight: FontWeight.w600)),
      ]),
      const SizedBox(height: 10),
      ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(
        value: progress, minHeight: 6, color: MP.purple, backgroundColor: MP.lavender)),
    ])),
  );

  Widget _simpleBars() => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [42,65,51,78,48,35,22].asMap().entries.map((e) => Column(
      mainAxisAlignment: MainAxisAlignment.end, children: [
        Container(width: 22, height: e.value * 1.55,
          decoration: BoxDecoration(
            color: e.key == 4 ? MP.purple : MP.purple2.withOpacity(.55),
            borderRadius: BorderRadius.circular(8))),
        const SizedBox(height: 7),
        Text(['M','T','W','T','F','S','S'][e.key], style: const TextStyle(fontSize: 9, color: MP.muted)),
      ],
    )).toList(),
  );

  Widget _historyRow(String title, String subtitle, IconData icon) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(padding: const EdgeInsets.all(14), child: Row(children: [
      Container(width: 37, height: 37, decoration: BoxDecoration(color: MP.lavender, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: MP.purple, size: 19)),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11)),
        Text(subtitle, style: const TextStyle(color: MP.muted, fontSize: 10)),
      ])),
      const Icon(Icons.chevron_right_rounded, color: MP.muted),
    ])),
  );

  Widget _personRow(String title, String subtitle, String initials, {String? action}) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Row(children: [
      CircleAvatar(backgroundColor: MP.lavender, child: Text(initials, style: const TextStyle(color: MP.purple, fontWeight: FontWeight.w800))),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        Text(subtitle, style: const TextStyle(fontSize: 10, color: MP.muted)),
      ])),
      if (action != null) OutlinedButton(onPressed: () => Get.snackbar('Friends', 'Friend request sent'),
        child: Text(action, style: const TextStyle(fontSize: 10))),
    ])),
  );

  Widget _battlePlayer(String name, String score, String emoji) => Column(children: [
    Text(emoji, style: const TextStyle(fontSize: 35)),
    Text(name, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
    Text(score, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: MP.purple)),
    const Text('reels', style: TextStyle(fontSize: 9, color: MP.muted)),
  ]);

  Widget _rank(int rank, String name, String score, String emoji) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Row(children: [
      Text('$rank', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: MP.purple)),
      const SizedBox(width: 13), Text(emoji, style: const TextStyle(fontSize: 25)),
      const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        Text(score, style: const TextStyle(fontSize: 10, color: MP.muted)),
      ])),
      if (rank == 2) const Pill('YOU'),
    ])),
  );

  Widget _settingRow(String title, String subtitle, bool value) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        Text(subtitle, style: const TextStyle(fontSize: 10, color: MP.muted)),
      ])),
      Switch(value: value == enabled ? enabled : (title.hashCode.isEven ? enabled2 : value),
        activeColor: MP.purple, onChanged: (v) => setState(() {
          if (title.hashCode.isEven) { enabled2 = v; } else { enabled = v; }
        })),
    ])),
  );

  Widget _checkApp(String title, IconData icon, bool initial) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Row(children: [
      Icon(icon, color: MP.purple), const SizedBox(width: 12),
      Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
      Checkbox(value: initial, activeColor: MP.purple, onChanged: (v) => setState(() => selected++)),
    ])),
  );

  Widget _navRow(String title, IconData icon, String route) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(onTap: () => Get.toNamed(route), child: Row(children: [
      Icon(icon, color: MP.purple, size: 21), const SizedBox(width: 12),
      Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
      const Icon(Icons.chevron_right_rounded, color: MP.muted),
    ])),
  );

  Widget _faqTile(String q, String a) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: ExpansionTile(
      tilePadding: EdgeInsets.zero, childrenPadding: EdgeInsets.only(bottom: 8),
      title: Text(q, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      iconColor: MP.purple,
      children: [Text(a, style: const TextStyle(color: MP.muted, fontSize: 11, height: 1.5))],
    )),
  );

  Widget _feature(String title, String subtitle, IconData icon) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(child: Row(children: [
      Container(width: 38, height: 38, decoration: BoxDecoration(color: MP.lavender, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: MP.purple)),
      const SizedBox(width: 11), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        Text(subtitle, style: const TextStyle(fontSize: 10, color: MP.muted)),
      ])),
      const Icon(Icons.check_circle_rounded, color: MP.green, size: 18),
    ])),
  );

  Widget _planCard(String title, String price, String subtitle, bool popular) => MPCard(
    color: popular ? MP.lavender : Colors.white,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))),
        if (popular) const Pill('BEST VALUE'),
      ]),
      const SizedBox(height: 8),
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text(price, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: MP.purple)),
        const SizedBox(width: 6), Padding(padding: const EdgeInsets.only(bottom: 6),
          child: Text(subtitle, style: const TextStyle(fontSize: 10, color: MP.muted))),
      ]),
      const Divider(color: MP.line),
      const _Bullet('Advanced usage insights', Icons.check_circle_rounded),
      const _Bullet('Custom daily goals', Icons.check_circle_rounded),
      const _Bullet('Premium themes', Icons.check_circle_rounded),
    ]),
  );
}

class _Bullet extends StatelessWidget {
  final String text;
  final IconData icon;
  const _Bullet(this.text, this.icon);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(children: [
      Icon(icon, color: MP.green, size: 17), const SizedBox(width: 9),
      Expanded(child: Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600))),
    ]),
  );
}
