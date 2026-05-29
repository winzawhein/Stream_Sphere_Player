import 'package:flutter/material.dart';
import 'package:stream_sphere_player/stream_sphere_player_widget.dart';
import 'package:stream_sphere_player/stream_sphere_player.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Stream Sphere Demo',
        home: Scaffold(
          appBar: AppBar(title: const Text('Stream Sphere Demo')),
          body: VideoDemo(),
        )
      );
}

class VideoDemo extends StatelessWidget {
  VideoDemo({super.key});
  final StreamSphereController controller = StreamSphereController();
  final videoUrl = 'https://test-videos.co.uk/vids/bigbuckbunny/mp4/h264/720/Big_Buck_Bunny_720_10s_1MB.mp4';
  @override
  Widget build(BuildContext context) => Column(
        children: [
          Expanded(
            child: StreamSpherePlayerWidget(url: videoUrl),
          ),
          Row(
            children: [
              IconButton(icon: const Icon(Icons.play_arrow), onPressed: () => controller.play(videoUrl)),
              IconButton(icon: const Icon(Icons.pause), onPressed: controller.pause),
            ],
          ),
        ],
      );
}