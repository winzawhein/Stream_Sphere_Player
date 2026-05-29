package your.org.stream_sphere_player

import android.content.Context
import android.widget.FrameLayout
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class StreamSpherePlayerPlugin: FlutterPlugin {
    private lateinit var channel: MethodChannel

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, "stream_sphere_player")
        binding.platformViewRegistry.registerViewFactory("stream_sphere_player_view", StreamSpherePlayerFactory(binding.binaryMessenger))
    }
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}

class StreamSpherePlayerFactory(messenger: io.flutter.plugin.common.BinaryMessenger) :
    PlatformViewFactory(io.flutter.plugin.common.StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, id: Int, obj: Any?): PlatformView {
        val params = obj as? Map<String, Any?>
        val url = params?.get("url") as? String
        return StreamSpherePlatformView(context, url)
    }
}

class StreamSpherePlatformView(context: Context, url: String?): PlatformView {
    private val playerView = FrameLayout(context)
    init {
        // TODO: Integrate ExoPlayer for 'url'
    }
    override fun getView() = playerView
    override fun dispose() {}
}