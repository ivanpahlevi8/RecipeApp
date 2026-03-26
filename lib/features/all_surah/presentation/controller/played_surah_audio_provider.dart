import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'played_surah_audio_provider.g.dart';

@riverpod
class PLayedSurahAudio extends _$PLayedSurahAudio {
  @override
  Future<String> build() async {
    return "";
  }

  Future<void> setIdCard(String data) async {
    print("Change State : $data");
    state = AsyncValue.data(data);
  }
}
