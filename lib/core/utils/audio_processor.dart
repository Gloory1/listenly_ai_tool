import 'dart:typed_data';
import 'dart:isolate';

class AudioSegment {
  /// Raw PCM bytes (no WAV header) for a single dialogue line.
  final Uint8List pcmData;

  /// The spoken text content of this segment (used in SRT).
  final String text;

  /// The speaker's name — written into the SRT entry alongside the spoken text.
  final String? characterName;

  /// The original emotion modifier (e.g., "happy") — stored for the
  /// background translation/stripping step in Task 6.
  final String? emotionModifier;

  AudioSegment({
    required this.pcmData,
    required this.text,
    this.characterName,
    this.emotionModifier,
  });
}

class AudioProcessingResult {
  final Uint8List finalWav;
  final String srtContent;

  AudioProcessingResult({required this.finalWav, required this.srtContent});
}

class AudioProcessor {
  /// Entry point for the Isolate to stitch PCM and calculate SRT.
  static Future<AudioProcessingResult> stitchAndCalculate(List<AudioSegment> segments, int sampleRate, int bitDepth, int channels) async {
    return await Isolate.run(() {
      final BytesBuilder wavBuilder = BytesBuilder();
      final StringBuffer srtBuilder = StringBuffer();
      
      int currentByteOffset = 0;
      const int paddingMs = 200;
      final int bytesPerSecond = sampleRate * channels * (bitDepth ~/ 8);
      final int paddingBytes = (paddingMs * bytesPerSecond) ~/ 1000;

      for (int i = 0; i < segments.length; i++) {
        final segment = segments[i];
        
        // Calculate SRT Timestamps
        final startTimeMs = (currentByteOffset * 1000) ~/ bytesPerSecond;
        final durationMs = (segment.pcmData.length * 1000) ~/ bytesPerSecond;
        final endTimeMs = startTimeMs + durationMs;

        srtBuilder.writeln('${i + 1}');
        srtBuilder.writeln('${_formatTimestamp(startTimeMs)} --> ${_formatTimestamp(endTimeMs)}');
        // Include speaker name in the base SRT so it can be stripped in the background publish step
        final srtLine = segment.characterName != null
            ? '${segment.characterName}: ${segment.text}'
            : segment.text;
        srtBuilder.writeln(srtLine);
        srtBuilder.writeln();

        // Add PCM Data
        wavBuilder.add(segment.pcmData);
        currentByteOffset += segment.pcmData.length;

        // Add Padding (Silence)
        if (i < segments.length - 1) {
          wavBuilder.add(Uint8List(paddingBytes));
          currentByteOffset += paddingBytes;
        }
      }

      final finalPcm = wavBuilder.takeBytes();
      final wavHeader = _createWavHeader(finalPcm.length, sampleRate, bitDepth, channels);
      
      final completeWav = Uint8List(wavHeader.length + finalPcm.length);
      completeWav.setRange(0, wavHeader.length, wavHeader);
      completeWav.setRange(wavHeader.length, completeWav.length, finalPcm);

      return AudioProcessingResult(
        finalWav: completeWav,
        srtContent: srtBuilder.toString(),
      );
    });
  }

  static String _formatTimestamp(int totalMs) {
    final int hours = totalMs ~/ 3600000;
    final int minutes = (totalMs % 3600000) ~/ 60000;
    final int seconds = (totalMs % 60000) ~/ 1000;
    final int milliseconds = totalMs % 1000;

    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')},${milliseconds.toString().padLeft(3, '0')}';
  }

  static Uint8List _createWavHeader(int pcmLength, int sampleRate, int bitDepth, int channels) {
    final int byteRate = sampleRate * channels * bitDepth ~/ 8;
    final int blockAlign = channels * bitDepth ~/ 8;
    final int fileSize = 36 + pcmLength;

    final header = ByteData(44);
    header.setUint8(0, 0x52); // R
    header.setUint8(1, 0x49); // I
    header.setUint8(2, 0x46); // F
    header.setUint8(3, 0x46); // F
    header.setUint32(4, fileSize, Endian.little);
    header.setUint8(8, 0x57); // W
    header.setUint8(9, 0x41); // A
    header.setUint8(10, 0x56); // V
    header.setUint8(11, 0x45); // E
    
    // fmt chunk
    header.setUint8(12, 0x66); // f
    header.setUint8(13, 0x6D); // m
    header.setUint8(14, 0x74); // t
    header.setUint8(15, 0x20); // ' '
    header.setUint32(16, 16, Endian.little);
    header.setUint16(20, 1, Endian.little); // PCM
    header.setUint16(22, channels, Endian.little);
    header.setUint32(24, sampleRate, Endian.little);
    header.setUint32(28, byteRate, Endian.little);
    header.setUint16(32, blockAlign, Endian.little);
    header.setUint16(34, bitDepth, Endian.little);

    // data chunk
    header.setUint8(36, 0x64); // d
    header.setUint8(37, 0x61); // a
    header.setUint8(38, 0x74); // t
    header.setUint8(39, 0x61); // a
    header.setUint32(40, pcmLength, Endian.little);

    return header.buffer.asUint8List();
  }
}
