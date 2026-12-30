import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../l10n/l10n.dart';
import '../services/audio_service.dart';
import '../theme/app_theme.dart';

/// Plays a single ayah on repeat while the user drills it.
class AyahRepeatButton extends StatefulWidget {
  final int surahNumber;
  final int ayahNumber;

  const AyahRepeatButton({
    super.key,
    required this.surahNumber,
    required this.ayahNumber,
  });

  @override
  State<AyahRepeatButton> createState() => _AyahRepeatButtonState();
}

class _AyahRepeatButtonState extends State<AyahRepeatButton> {
  @override
  void didUpdateWidget(AyahRepeatButton old) {
    super.didUpdateWidget(old);
    // Moving on to the next ayah ends the repetition of the previous one.
    if (old.surahNumber != widget.surahNumber ||
        old.ayahNumber != widget.ayahNumber) {
      AudioService.instance.stopAyah();
    }
  }

  @override
  void dispose() {
    AudioService.instance.stopAyah();
    super.dispose();
  }

  Future<void> _toggle(bool active) async {
    if (active) {
      await AudioService.instance.stop();
      if (mounted) setState(() {});
      return;
    }
    final messenger = ScaffoldMessenger.maybeOf(context);
    final message = context.l10n.audioUnavailable;
    final result = AudioService.instance.loopAyah(
      widget.surahNumber,
      widget.ayahNumber,
    );
    setState(() {});
    final ok = await result;
    if (!ok) messenger?.showSnackBar(SnackBar(content: Text(message)));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PlayerState>(
      stream: AudioService.instance.player.playerStateStream,
      builder: (context, snapshot) {
        final active =
            AudioService.instance.loadedAyah ==
            (widget.surahNumber, widget.ayahNumber);
        final loading =
            active &&
            (snapshot.data?.processingState == ProcessingState.loading ||
                snapshot.data?.processingState == ProcessingState.buffering);
        return TextButton.icon(
          onPressed: () => _toggle(active),
          style: TextButton.styleFrom(foregroundColor: AppColors.emerald400),
          icon: loading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.emerald400,
                  ),
                )
              : Icon(active ? Icons.stop_circle : Icons.repeat_one, size: 20),
          label: Text(
            active ? context.l10n.stopRepeat : context.l10n.repeatAyah,
            style: uiText(context, color: AppColors.emerald400, fontSize: 13),
          ),
        );
      },
    );
  }
}
