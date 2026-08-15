// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class YouTubeEmbedPlayer extends StatefulWidget {
  final String videoId;

  const YouTubeEmbedPlayer({super.key, required this.videoId});

  @override
  State<YouTubeEmbedPlayer> createState() => _YouTubeEmbedPlayerState();
}

class _YouTubeEmbedPlayerState extends State<YouTubeEmbedPlayer> {
  late String _viewType;

  @override
  void initState() {
    super.initState();
    _viewType = 'youtube-player-${widget.videoId}-${DateTime.now().millisecondsSinceEpoch}';

    if (kIsWeb) {
      ui_web.platformViewRegistry.registerViewFactory(
        _viewType,
        (int viewId) {
          final iframe = html.IFrameElement()
            ..src = 'https://www.youtube-nocookie.com/embed/${widget.videoId}?autoplay=1&rel=0&modestbranding=1&enablejsapi=1'
            ..style.border = 'none'
            ..style.width = '100%'
            ..style.height = '100%'
            ..allow = 'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share'
            ..allowFullscreen = true;
          return iframe;
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return HtmlElementView(viewType: _viewType);
    }

    return Container(
      color: Colors.black,
      child: const Center(
        child: Text('Web only embed', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}