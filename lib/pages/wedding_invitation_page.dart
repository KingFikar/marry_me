import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import '../data/wedding_data.dart';
import '../theme/wedding_theme.dart';
import '../widgets/cover_overlay.dart';
import '../widgets/editorial_reveal.dart';
import '../widgets/sections/couple_section.dart';
import '../widgets/sections/event_section.dart';
import '../widgets/sections/gallery_section.dart';
import '../widgets/sections/gift_rsvp_section.dart';
import '../widgets/sections/hero_section.dart';
import '../widgets/sections/story_section.dart';

class WeddingInvitationPage extends StatefulWidget {
  const WeddingInvitationPage({super.key});

  @override
  State<WeddingInvitationPage> createState() => _WeddingInvitationPageState();
}

class _WeddingInvitationPageState extends State<WeddingInvitationPage> {
  final ScrollController _scrollController = ScrollController();
  final AudioPlayer _audioPlayer = AudioPlayer();

  final _heroKey = GlobalKey();
  final _coupleKey = GlobalKey();
  final _storyKey = GlobalKey();
  final _eventKey = GlobalKey();
  final _galleryKey = GlobalKey();
  final _rsvpKey = GlobalKey();

  bool _isInvitationOpened = false;
  bool _isMusicPlaying = false;
  bool _hasStartedAudio = false;
  bool _isScrolledPastHero = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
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
    final scrolled = _scrollController.hasClients && _scrollController.offset > 120;
    if (scrolled != _isScrolledPastHero) {
      setState(() => _isScrolledPastHero = scrolled);
    }
  }

  @override
  void dispose() {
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

  void _scrollToSection(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _openInvitation() async {
    setState(() {
      _isInvitationOpened = true;
      _isMusicPlaying = true;
    });
    await _startMusic();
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
      // Fallback if preloaded source hasn't started yet.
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
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                KeyedSubtree(
                  key: _heroKey,
                  child: HeroSection(
                    isInvitationOpened: _isInvitationOpened,
                    onScrollToCouple: () => _scrollToSection(_coupleKey),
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
              ],
            ),
          ),

          // Sticky Minimalist Top Navigation Bar
          if (_isInvitationOpened)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _TopNavBar(
                isScrolled: _isScrolledPastHero,
                isMobile: isMobile,
                onSelectHero: () => _scrollToSection(_heroKey),
                onSelectCouple: () => _scrollToSection(_coupleKey),
                onSelectStory: () => _scrollToSection(_storyKey),
                onSelectEvent: () => _scrollToSection(_eventKey),
                onSelectGallery: () => _scrollToSection(_galleryKey),
                onSelectRsvp: () => _scrollToSection(_rsvpKey),
              ),
            ),

          // Floating Ambient Music Toggle & Back-to-Top Control
          if (_isInvitationOpened)
            Positioned(
              right: isMobile ? 16 : 28,
              bottom: isMobile ? 20 : 28,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSlide(
                    duration: const Duration(milliseconds: 300),
                    offset: _isScrolledPastHero
                        ? Offset.zero
                        : const Offset(0, 0.4),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: _isScrolledPastHero ? 1.0 : 0.0,
                      child: IgnorePointer(
                        ignoring: !_isScrolledPastHero,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _FloatingCircleButton(
                            icon: Icons.keyboard_arrow_up_rounded,
                            tooltip: 'Kembali ke atas',
                            onTap: () => _scrollToSection(_heroKey),
                          ),
                        ),
                      ),
                    ),
                  ),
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

class _TopNavBar extends StatelessWidget {
  const _TopNavBar({
    required this.isScrolled,
    required this.isMobile,
    required this.onSelectHero,
    required this.onSelectCouple,
    required this.onSelectStory,
    required this.onSelectEvent,
    required this.onSelectGallery,
    required this.onSelectRsvp,
  });

  final bool isScrolled;
  final bool isMobile;
  final VoidCallback onSelectHero;
  final VoidCallback onSelectCouple;
  final VoidCallback onSelectStory;
  final VoidCallback onSelectEvent;
  final VoidCallback onSelectGallery;
  final VoidCallback onSelectRsvp;

  @override
  Widget build(BuildContext context) {
    final bgColor = isScrolled
        ? WeddingColors.obsidian.withValues(alpha: 0.94)
        : Colors.transparent;
    final borderColor = isScrolled
        ? WeddingColors.pureWhite.withValues(alpha: 0.12)
        : Colors.transparent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 48,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: onSelectHero,
              child: Text(
                WeddingData.monogram,
                style: WeddingTypography.editorialSubheading(
                  color: WeddingColors.pureWhite,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          if (isMobile)
            PopupMenuButton<VoidCallback>(
              icon: const Icon(
                Icons.menu,
                color: WeddingColors.pureWhite,
                size: 22,
              ),
              color: WeddingColors.obsidian,
              onSelected: (callback) => callback(),
              itemBuilder: (context) => [
                _mobileMenuItem('Couple', onSelectCouple),
                _mobileMenuItem('Story', onSelectStory),
                _mobileMenuItem('Event', onSelectEvent),
                _mobileMenuItem('Gallery', onSelectGallery),
                _mobileMenuItem('RSVP', onSelectRsvp),
              ],
            )
          else
            Row(
              children: [
                _NavLink(label: 'COUPLE', onTap: onSelectCouple),
                _NavLink(label: 'STORY', onTap: onSelectStory),
                _NavLink(label: 'EVENT', onTap: onSelectEvent),
                _NavLink(label: 'GALLERY', onTap: onSelectGallery),
                _NavLink(label: 'RSVP', onTap: onSelectRsvp, isLast: true),
              ],
            ),
        ],
      ),
    );
  }

  PopupMenuItem<VoidCallback> _mobileMenuItem(
    String label,
    VoidCallback onTap,
  ) {
    return PopupMenuItem<VoidCallback>(
      value: onTap,
      child: Text(
        label.toUpperCase(),
        style: WeddingTypography.overline(
          color: WeddingColors.pureWhite,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.label,
    required this.onTap,
    this.isLast = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isLast;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: widget.isLast ? 0 : 28),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Text(
            widget.label,
            style: WeddingTypography.overline(
              color: _hovered
                  ? WeddingColors.pureWhite
                  : WeddingColors.pureWhite.withValues(alpha: 0.72),
              fontSize: 10.5,
            ),
          ),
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
            width: 46,
            height: 46,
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

