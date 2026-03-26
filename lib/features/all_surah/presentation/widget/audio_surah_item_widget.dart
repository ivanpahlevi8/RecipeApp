import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:quran_project/core/services/service_locator.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_ayat_audio_entity.dart';
import 'package:quran_project/features/all_surah/presentation/controller/played_surah_audio_provider.dart';

class AudioSurahItemWidget extends ConsumerStatefulWidget {
  final SurahAyatAudioEntity surahAyatAudioEntity;
  const AudioSurahItemWidget({super.key, required this.surahAyatAudioEntity});

  @override
  ConsumerState<AudioSurahItemWidget> createState() =>
      _AudioSurahItemWidgetState();
}

class _AudioSurahItemWidgetState extends ConsumerState<AudioSurahItemWidget> {
  // create string duration fromating function
  String formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60);
    final second = d.inSeconds.remainder(60);
    return "${minutes.toString().padLeft(2, '0')}:${second.toString().padLeft(2, '0')}";
  }

  late final AudioPlayer player;

  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration?>? _durationSub;
  StreamSubscription<PlayerState>? _playerStateSub;

  @override
  void initState() {
    super.initState();

    player = sl<AudioPlayer>();
  }

  @override
  void dispose() {
    _positionSub?.cancel();
    _durationSub?.cancel();
    _playerStateSub?.cancel();
    super.dispose();
  }

  void _startListeningToStreams() {
    _positionSub?.cancel();
    _durationSub?.cancel();
    _playerStateSub?.cancel();

    _positionSub = player.positionStream.listen((p) {
      setState(() {
        position = p;
      });
    });

    _durationSub = player.durationStream.listen((d) {
      if (d != null) {
        setState(() {
          duration = d;
        });
      }
    });

    _playerStateSub = player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        setState(() {
          position = Duration.zero;
          duration = Duration.zero;
        });
        player.stop();
      }
    });
  }

  // create function to handle play and pause
  void handlePlayPause() async {
    final currentId = ref.read(pLayedSurahAudioProvider).value;
    final thisId = widget.surahAyatAudioEntity.surahArabText;

    if (currentId != thisId) {
      await ref.read(pLayedSurahAudioProvider.notifier).setIdCard(thisId);

      setState(() {
        position = Duration.zero;
        duration = Duration.zero;
      });

      await player.stop();
      await player.setUrl(widget.surahAyatAudioEntity.audioSource);
      _startListeningToStreams();
      player.play();
    } else {
      if (player.playing) {
        player.pause();
      } else {
        player.play();
      }
    }
  }

  // create function to handle seek
  void handleSeek(double value) {
    player.seek(Duration(seconds: value.toInt()));
  }

  @override
  Widget build(BuildContext context) {
    final isCurrent = ref.watch(pLayedSurahAudioProvider).maybeWhen(
          data: (value) => value == widget.surahAyatAudioEntity.surahArabText,
          orElse: () => false,
        );

    if (!isCurrent && position != Duration.zero) {
      // Clean UI for inactive card
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          position = Duration.zero;
          duration = Duration.zero;
        });
      });
    }

    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 6,
        horizontal: 12,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 14.0,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(
          Radius.circular(8.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black45.withOpacity(0.8),
            offset: Offset(4, 8),
            blurRadius: 8.0,
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  widget.surahAyatAudioEntity.surahArabText,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  maxLines: null,
                  overflow: TextOverflow.visible,
                  softWrap: true,
                  textAlign: TextAlign.center,
                ),
              )
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            children: [
              IconButton(
                onPressed: handlePlayPause,
                icon: Icon(Icons.play_arrow),
              ),
              Expanded(
                child: Slider(
                  min: 0.0,
                  max: duration.inSeconds.toDouble().clamp(1, double.infinity),
                  value: position.inSeconds
                      .clamp(0, duration.inSeconds)
                      .toDouble(),
                  onChanged: handleSeek,
                ),
              ),
              Text(
                formatDuration(position),
              ),
              SizedBox(
                height: 16,
                width: 4,
                child: VerticalDivider(
                  width: 2,
                  thickness: 1,
                  color: Colors.black,
                ),
              ),
              Text(
                formatDuration(duration),
              )
            ],
          ),
        ],
      ),
    );
  }
}
