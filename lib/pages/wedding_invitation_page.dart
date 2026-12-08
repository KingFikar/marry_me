import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/wedding_theme.dart';
import '../widgets/cover_overlay.dart';
import '../widgets/editorial_reveal.dart';
import '../widgets/sections/couple_section.dart';
import '../widgets/sections/event_section.dart';
import '../widgets/sections/gallery_section.dart';
import '../widgets/sections/gift_rsvp_section.dart';
import '../widgets/sections/hero_section.dart';
import '../widgets/sections/story_section.dart';

enum _InvitationSection { hero, couple, story, event, gallery, rsvp }

class WeddingInvitationPage extends StatefulWidget {
  const WeddingInvitationPage({super.key});

  @override
  State<WeddingInvitationPage> createState() => _WeddingInvitationPageState();
}

class _WeddingInvitationPageState extends State<WeddingInvitationPage>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final AudioPlayer _audioPlayer = AudioPlayer();

  final _heroKey = GlobalKey();
  final _coupleKey = GlobalKey();
  final _storyKey = GlobalKey();
  final _eventKey = GlobalKey();
  final _galleryKey = GlobalKey();
  final _rsvpKey = GlobalKey();

  late final Ticker _autoScrollTicker;
  Duration? _lastTickElapsed;
  Timer? _autoScrollStartTimer;

  bool _isInvitationOpened = false;
  bool _isMusicPlaying = false;
  bool _hasStartedAudio = false;
  bool _isAutoScrolling = false;
  bool _isProgrammaticScroll = false;
  _InvitationSection _activeSection = _InvitationSection.hero;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _autoScrollTicker = createTicker(_onAutoScrollTick);
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      await _audioPlayer.setSource(AssetSource('lagufix.mp3'));
      _hasStartedAudio = true;
    } catch (_) {
      // Ignore in headless test environments without platform channels.
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    _updateActiveSection();
  }

  void _updateActiveSection() {
    final entries = <(_InvitationSection, GlobalKey)>[
      (_InvitationSection.rsvp, _rsvpKey),
      (_InvitationSection.gallery, _galleryKey),
      (_InvitationSection.event, _eventKey),
      (_InvitationSection.story, _storyKey),
      (_InvitationSection.couple, _coupleKey),
      (_InvitationSection.hero, _heroKey),
    ];

    final threshold = MediaQuery.sizeOf(context).height * 0.42;
    _InvitationSection detected = _InvitationSection.hero;

    for (final (section, key) in entries) {
      final renderObject = key.currentContext?.findRenderObject();
      if (renderObject is RenderBox && renderObject.hasSize) {
        final dy = renderObject.localToGlobal(Offset.zero).dy;
        if (dy <= threshold) {
          detected = section;
          break;
        }
      }
    }

    if (detected != _activeSection) {
      setState(() => _activeSection = detected);
    }
  }

  void _onAutoScrollTick(Duration elapsed) {
    if (!_isAutoScrolling || !_scrollController.hasClients) return;

    final prev = _lastTickElapsed;
    _lastTickElapsed = elapsed;
    if (prev == null) return;

    final dtSeconds = (elapsed - prev).inMicroseconds / 1000000.0;
    if (dtSeconds <= 0 || dtSeconds > 0.1) return;

    final maxExtent = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;

    if (current >= maxExtent - 1.0) {
      _stopAutoScroll();
      return;
    }

    // Smooth cinematic reading pace (~34 px/sec).
    const double pixelsPerSecond = 34.0;
    final nextOffset = (current + pixelsPerSecond * dtSeconds).clamp(0.0, maxExtent);
    _isProgrammaticScroll = true;
    _scrollController.jumpTo(nextOffset);
    _isProgrammaticScroll = false;
  }

  void _startAutoScroll() {
    if (_isAutoScrolling) return;
    _lastTickElapsed = null;
    setState(() => _isAutoScrolling = true);
    if (!_autoScrollTicker.isActive) {
      _autoScrollTicker.start();
    }
  }

  void _stopAutoScroll() {
    _autoScrollStartTimer?.cancel();
    if (_autoScrollTicker.isActive) {
      _autoScrollTicker.stop();
    }
    _lastTickElapsed = null;
    if (_isAutoScrolling && mounted) {
      setState(() => _isAutoScrolling = false);
    }
  }

  void _toggleAutoScroll() {
    if (_isAutoScrolling) {
      _stopAutoScroll();
    } else {
      if (_scrollController.hasClients &&
          _scrollController.offset >=
              _scrollController.position.maxScrollExtent - 4) {
        _scrollController.jumpTo(0);
      }
      _startAutoScroll();
    }
  }

  @override
  void dispose() {
    _autoScrollStartTimer?.cancel();
    _autoScrollTicker.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  String _resolveGuestName() {
    final toParam = Uri.base.queryParameters['to']?.trim();
    if (toParam != null && toParam.isNotEmpty) {
      return toParam;
    }
    return 'Tamu Undangan Terhormat';
  }

  Future<void> _scrollToSection(_InvitationSection section) async {
    _stopAutoScroll();
    final key = switch (section) {
      _InvitationSection.hero => _heroKey,
      _InvitationSection.couple => _coupleKey,
      _InvitationSection.story => _storyKey,
      _InvitationSection.event => _eventKey,
      _InvitationSection.gallery => _galleryKey,
      _InvitationSection.rsvp => _rsvpKey,
    };

    final ctx = key.currentContext;
    if (ctx == null) return;

    _isProgrammaticScroll = true;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
    _isProgrammaticScroll = false;
    if (mounted) {
      setState(() => _activeSection = section);
    }
  }

  Future<void> _openInvitation() async {
    setState(() {
      _isInvitationOpened = true;
      _isMusicPlaying = true;
    });
    _startMusic();

    // Begin gentle cinematic auto-scroll after cover & hero reveal settle.
    _autoScrollStartTimer?.cancel();
    _autoScrollStartTimer = Timer(const Duration(milliseconds: 1400), () {
      if (mounted && _isInvitationOpened) {
        _startAutoScroll();
      }
    });
  }

  Future<void> _startMusic() async {
    try {
      if (!_hasStartedAudio) {
        await _audioPlayer.play(AssetSource('lagufix.mp3'));
        _hasStartedAudio = true;
      } else {
        await _audioPlayer.resume();
      }
    } catch (_) {
      try {
        await _audioPlayer.play(AssetSource('lagufix.mp3'));
        _hasStartedAudio = true;
      } catch (_) {}
    }
  }

  Future<void> _toggleMusic() async {
    final nextState = !_isMusicPlaying;
    setState(() => _isMusicPlaying = nextState);
    try {
      if (nextState) {
        await _startMusic();
      } else {
        await _audioPlayer.pause();
      }
    } catch (_) {
      // Ignore in headless test environments without platform channels.
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          nextState ? 'Memutar musik latar' : 'Musik latar dijeda',
          style: WeddingTypography.body(
            color: WeddingColors.pureWhite,
            fontSize: 13,
          ),
        ),
        backgroundColor: WeddingColors.obsidian,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 760;

    return Scaffold(
      backgroundColor: WeddingColors.alabaster,
      body: Stack(
        children: [
          // Main Scrollable Invitation Content
          NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              if (!_isProgrammaticScroll &&
                  _isAutoScrolling &&
                  notification.direction != ScrollDirection.idle) {
                _stopAutoScroll();
              }
              return false;
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  KeyedSubtree(
                    key: _heroKey,
                    child: HeroSection(
                      isInvitationOpened: _isInvitationOpened,
                      onScrollToCouple: () =>
                          _scrollToSection(_InvitationSection.couple),
                    ),
                  ),
                  KeyedSubtree(
                    key: _coupleKey,
                    child: const CoupleSection(),
                  ),
                  KeyedSubtree(
                    key: _storyKey,
                    child: const StorySection(),
                  ),
                  KeyedSubtree(
                    key: _eventKey,
                    child: const EventSection(),
                  ),
                  KeyedSubtree(
                    key: _galleryKey,
                    child: const GallerySection(),
                  ),
                  KeyedSubtree(
                    key: _rsvpKey,
                    child: const GiftRsvpSection(),
                  ),
                  // Breathing room so floating bottom navbar doesn't overlap footer text
                  Container(
                    width: double.infinity,
                    height: 82,
                    color: WeddingColors.obsidian,
                  ),
                ],
              ),
            ),
          ),

          // Floating Auto-Scroll & Music Controls (Right Side above Bottom Dock)
          if (_isInvitationOpened)
            Positioned(
              right: isMobile ? 14 : 24,
              bottom: 94,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _FloatingCircleButton(
                    icon: _isAutoScrolling
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    tooltip: _isAutoScrolling
                        ? 'Jeda Auto-Scroll'
                        : 'Putar Auto-Scroll',
                    isHighlighted: _isAutoScrolling,
                    onTap: _toggleAutoScroll,
                  ),
                  const SizedBox(height: 10),
                  _FloatingCircleButton(
                    customChild: AnimatedEqualizerBars(
                      isPlaying: _isMusicPlaying,
                      color: _isMusicPlaying
                          ? WeddingColors.pureWhite
                          : WeddingColors.obsidian,
                    ),
                    tooltip: _isMusicPlaying
                        ? 'Matikan musik latar'
                        : 'Putar musik latar',
                    isHighlighted: _isMusicPlaying,
                    onTap: _toggleMusic,
                  ),
                ],
              ),
            ),

          // Floating Luxury Bottom Navigation Dock
          if (_isInvitationOpened)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: SafeArea(
                top: false,
                child: Center(
                  child: _BottomDockNav(
                    activeSection: _activeSection,
                    onSelectSection: _scrollToSection,
                  ),
                ),
              ),
            ),

          // Dramatic Cover Overlay ("Buka Undangan")
          AnimatedPositioned(
            duration: const Duration(milliseconds: 850),
            curve: Curves.easeInOutCubic,
            top: _isInvitationOpened ? -MediaQuery.sizeOf(context).height : 0,
            left: 0,
            right: 0,
            height: MediaQuery.sizeOf(context).height,
            child: IgnorePointer(
              ignoring: _isInvitationOpened,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 650),
                opacity: _isInvitationOpened ? 0.0 : 1.0,
                child: CoverOverlay(
                  guestName: _resolveGuestName(),
                  onOpenInvitation: _openInvitation,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomDockNav extends StatelessWidget {
  const _BottomDockNav({
    required this.activeSection,
    required this.onSelectSection,
  });

  final _InvitationSection activeSection;
  final ValueChanged<_InvitationSection> onSelectSection;

  @override
  Widget build(BuildContext context) {
    final items = <(_InvitationSection, IconData, String)>[
      (_InvitationSection.hero, Icons.home_outlined, 'Home'),
      (_InvitationSection.couple, Icons.favorite_border_rounded, 'Couple'),
      (_InvitationSection.story, Icons.auto_stories_outlined, 'Story'),
      (_InvitationSection.event, Icons.calendar_today_outlined, 'Acara'),
      (_InvitationSection.gallery, Icons.photo_library_outlined, 'Galeri'),
      (_InvitationSection.rsvp, Icons.mark_email_read_outlined, 'RSVP'),
    ];

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: WeddingColors.obsidian.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: WeddingColors.pureWhite.withValues(alpha: 0.16),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: WeddingColors.obsidian.withValues(alpha: 0.35),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: items.map((item) {
            final (section, icon, label) = item;
            final isActive = activeSection == section;

            return Expanded(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSelectSection(section),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: isActive
                          ? WeddingColors.pureWhite
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          icon,
                          size: 18,
                          color: isActive
                              ? WeddingColors.obsidian
                              : WeddingColors.pureWhite.withValues(alpha: 0.72),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: WeddingTypography.body(
                            fontSize: 9.5,
                            height: 1.1,
                            fontWeight:
                                isActive ? FontWeight.w600 : FontWeight.w400,
                            color: isActive
                                ? WeddingColors.obsidian
                                : WeddingColors.pureWhite
                                    .withValues(alpha: 0.72),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _FloatingCircleButton extends StatelessWidget {
  const _FloatingCircleButton({
    this.icon,
    this.customChild,
    required this.tooltip,
    required this.onTap,
    this.isHighlighted = false,
  });

  final IconData? icon;
  final Widget? customChild;
  final String tooltip;
  final VoidCallback onTap;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: isHighlighted ? WeddingColors.obsidian : WeddingColors.pureWhite,
        shape: CircleBorder(
          side: BorderSide(
            color: isHighlighted
                ? WeddingColors.pureWhite.withValues(alpha: 0.4)
                : WeddingColors.obsidian,
            width: 1,
          ),
        ),
        elevation: 6,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: customChild ??
                  Icon(
                    icon,
                    size: 20,
                    color: isHighlighted
                        ? WeddingColors.pureWhite
                        : WeddingColors.obsidian,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
