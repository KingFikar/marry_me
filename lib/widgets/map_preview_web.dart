import 'dart:ui_web' as ui_web;
import 'package:material_ui/material_ui.dart';
import 'package:web/web.dart' as web;
import '../theme/wedding_theme.dart';

final Set<String> _registeredViewTypes = <String>{};

void openExternalUrl(String url) {
  web.window.open(url, '_blank');
}

class GoogleMapPreview extends StatefulWidget {
  const GoogleMapPreview({
    super.key,
    required this.query,
    required this.venueName,
    this.height = 190,
    this.isDark = false,
  });

  final String query;
  final String venueName;
  final double height;
  final bool isDark;

  @override
  State<GoogleMapPreview> createState() => _GoogleMapPreviewState();
}

class _GoogleMapPreviewState extends State<GoogleMapPreview> {
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewType = 'gmap-embed-${widget.query.hashCode}';

    if (!_registeredViewTypes.contains(_viewType)) {
      _registeredViewTypes.add(_viewType);
      final encodedQuery = Uri.encodeComponent(widget.query);
      final embedUrl =
          'https://maps.google.com/maps?q=$encodedQuery&t=&z=15&ie=UTF8&iwloc=&output=embed';

      ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
        final iframe = web.HTMLIFrameElement()
          ..src = embedUrl
          ..title = 'Peta ${widget.venueName}'
          ..loading = 'lazy'
          ..style.border = '0'
          ..style.width = '100%'
          ..style.height = '100%'
          ..style.filter = 'grayscale(85%) contrast(1.06)';
        return iframe;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.isDark
        ? WeddingColors.pureWhite.withValues(alpha: 0.22)
        : WeddingColors.hairlineLight;

    return Container(
      height: widget.height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(WeddingRadius.medium),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: HtmlElementView(viewType: _viewType),
    );
  }
}

