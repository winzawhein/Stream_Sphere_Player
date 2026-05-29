import Flutter
import UIKit
import AVKit

public class SwiftStreamSpherePlayerPlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        registrar.register(StreamSpherePlayerFactory(messenger: registrar.messenger()), withId: "stream_sphere_player_view")
        let channel = FlutterMethodChannel(name: "stream_sphere_player", binaryMessenger: registrar.messenger())
        let instance = SwiftStreamSpherePlayerPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
}

class StreamSpherePlayerFactory: NSObject, FlutterPlatformViewFactory {
    private var messenger: FlutterBinaryMessenger
    init(messenger: FlutterBinaryMessenger) { self.messenger = messenger; super.init() }
    func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        let dict = args as? [String: Any]
        let urlStr = dict?["url"] as? String ?? ""
        return StreamSpherePlatformView(frame: frame, url: urlStr)
    }
}

class StreamSpherePlatformView: NSObject, FlutterPlatformView {
    let _view: UIView
    private var player: AVPlayer?
    init(frame: CGRect, url: String) {
        let playerView = UIView(frame: frame)
        if let videoURL = URL(string: url) {
            player = AVPlayer(url: videoURL)
            let layer = AVPlayerLayer(player: player)
            layer.frame = playerView.bounds
            playerView.layer.addSublayer(layer)
            player?.play()
        }
        _view = playerView
        super.init()
    }
    func view() -> UIView { return _view }
}