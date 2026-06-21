import AppKit
import AVFoundation

class WallpaperWindow: NSWindow {
    var playerLayer: AVPlayerLayer?
    var playerLooper: AVPlayerLooper?
    var queuePlayer: AVQueuePlayer?
    
    init(screen: NSScreen) {
        super.init(contentRect: screen.frame, styleMask: [.borderless], backing: .buffered, defer: false)
        
        self.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopWindow)))
        self.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle]
        self.ignoresMouseEvents = true
        self.backgroundColor = .black
        self.hasShadow = false
        
        let view = NSView(frame: screen.frame)
        view.wantsLayer = true
        view.layer?.backgroundColor = NSColor.black.cgColor
        self.contentView = view
        
        self.makeKeyAndOrderFront(nil)
    }
    
    func play(url: URL) {
        let asset = AVURLAsset(url: url)
        let item = AVPlayerItem(asset: asset)
        
        queuePlayer = AVQueuePlayer(items: [item])
        playerLooper = AVPlayerLooper(player: queuePlayer!, templateItem: item)
        
        if playerLayer == nil {
            playerLayer = AVPlayerLayer(player: queuePlayer)
            playerLayer?.videoGravity = .resizeAspectFill
            if let view = self.contentView {
                playerLayer?.frame = view.bounds
                view.layer?.addSublayer(playerLayer!)
            }
        } else {
            playerLayer?.player = queuePlayer
        }
        
        queuePlayer?.play()
    }
}
