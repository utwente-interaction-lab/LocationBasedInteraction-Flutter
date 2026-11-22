import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/is_url.dart';

/// A play/pause button for an audio file from the assets folder or a url.
class SourceAudioPlayer extends StatefulWidget {
  const SourceAudioPlayer({
    super.key,
    required this.source,
    this.autoPlay = false,
  });

  final String source;
  final bool autoPlay;

  @override
  State<SourceAudioPlayer> createState() => _SourceAudioPlayerState();
}

class _SourceAudioPlayerState extends State<SourceAudioPlayer> {
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<PlayerState>? _stateSubscription;
  bool _isPlaying = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _player.audioCache = AudioCache(prefix: '');

    // Keep the play/pause button in sync with the player.
    _stateSubscription = _player.onPlayerStateChanged.listen((state) {
      setState(() => _isPlaying = state == PlayerState.playing);
    });

    if (widget.autoPlay) _play();
  }

  @override
  void dispose() {
    // Always clean up: this stops the audio when the user leaves the page.
    _stateSubscription?.cancel();
    _player.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    final Source source = isUrl(widget.source)
        ? UrlSource(widget.source)
        : AssetSource(widget.source);

    try {
      await _player.play(source);
    } catch (e) {
      if (mounted) setState(() => _error = 'The audio could not be played.');
    }
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _player.pause();
    } else if (_player.state == PlayerState.paused) {
      _player.resume();
    } else {
      _play();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) return Text(_error!);

    return FilledButton.icon(
      onPressed: _togglePlayPause,
      icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
      label: Text(_isPlaying ? 'Pause audio' : 'Play audio'),
    );
  }
}
