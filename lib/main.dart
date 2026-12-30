import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'data/quran_repository.dart';
import 'data/progress_repository.dart';
import 'data/reading_prefs.dart';
import 'data/tarmeez_repository.dart';
import 'l10n/l10n.dart';
import 'services/reminder_service.dart';
import 'theme/app_theme.dart';
import 'widgets/achievement_card.dart';
import 'widgets/ambient_background.dart';
import 'screens/library_screen.dart';
import 'screens/memorize_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/progress_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Fonts ship inside the app (assets/google_fonts); never download them.
  GoogleFonts.config.allowRuntimeFetching = false;
  // Keep progress details out of the phone's log.
  if (kReleaseMode) debugPrint = (String? message, {int? wrapWidth}) {};
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.darkerEmerald,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  // Load Quran data and memorization progress before app starts.
  await QuranRepository().init();
  await TarmeezRepository().init();
  await LocaleController().init();
  await ProgressController().init();
  await ReadingPrefs().init();
  await ReminderService().init();
  runApp(const RasykhApp());
}

class RasykhApp extends StatelessWidget {
  const RasykhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: LocaleController(),
      builder: (context, locale, _) => MaterialApp(
        onGenerateTitle: (context) => context.l10n.appNameCaps,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        localeResolutionCallback: LocaleController.resolve,
        home: const AppShell(),
      ),
    );
  }
}

/// Root scaffold with bottom navigation and ambient background.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver {
  int _currentIndex = 0;
  bool _showingMilestone = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ProgressController().pendingMilestone.addListener(_onMilestone);
  }

  /// Keeps the reminder's texts and review counts current: after a language
  /// change, and with today's progress whenever the app is left.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ReminderService().sync(context.l10n);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) ReminderService().sync(context.l10n);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    ProgressController().pendingMilestone.removeListener(_onMilestone);
    super.dispose();
  }

  /// Celebrates milestones over whatever screen is open, one at a time.
  Future<void> _onMilestone() async {
    final controller = ProgressController();
    final milestone = controller.pendingMilestone.value;
    if (milestone == null || _showingMilestone) return;
    _showingMilestone = true;
    // Let the completion screen settle before the card slides up.
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (mounted) await showAchievementSheet(context, milestone);
    _showingMilestone = false;
    controller.dismissMilestone();
  }

  static const _screens = [
    LibraryScreen(),
    MemorizeScreen(),
    QuizScreen(),
    ProgressScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Ambient animated background
          const AmbientBackground(),

          // Active screen (IndexedStack keeps state)
          IndexedStack(index: _currentIndex, children: _screens),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final l = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.glassFill,
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(
                0,
                Icons.menu_book_outlined,
                Icons.menu_book,
                l.navLibrary,
              ),
              _navItem(
                1,
                Icons.play_circle_outline,
                Icons.play_circle,
                l.navMemorize,
              ),
              _navItem(2, Icons.mic_none_outlined, Icons.mic, l.navVoice),
              _navItem(
                3,
                Icons.bar_chart_outlined,
                Icons.bar_chart,
                l.navProgress,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    int index,
    IconData iconOutlined,
    IconData iconFilled,
    String label,
  ) {
    final isActive = _currentIndex == index;
    return Semantics(
      label: label,
      button: true,
      selected: isActive,
      child: GestureDetector(
        onTap: () => setState(() => _currentIndex = index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive
                    ? Colors.white.withValues(alpha: 0.10)
                    : Colors.transparent,
              ),
              child: Icon(
                isActive ? iconFilled : iconOutlined,
                size: 24,
                color: isActive
                    ? AppColors.emerald400
                    : AppColors.emerald100.withValues(alpha: 0.50),
              ),
            ),
            if (isActive)
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.emerald400,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.emerald500.withValues(alpha: 0.60),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
