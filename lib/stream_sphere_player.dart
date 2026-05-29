import 'dart:async';
import 'package:flutter/services.dart';

class StreamSphereController {
  static const MethodChannel _channel = MethodChannel('stream_sphere_player');

  Future<void> play(String url) => _channel.invokeMethod('play', {'url': url});
  Future<void> pause() => _channel.invokeMethod('pause');
  Future<void> dispose() => _channel.invokeMethod('dispose');
}