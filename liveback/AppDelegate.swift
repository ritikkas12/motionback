import AppKit
import AVFoundation

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var windows: [WallpaperWindow] = []
    var currentVideoURL: URL?
    
    func applicationDidFinishLaunching(_ aNotification: Notification) {
        // Create the status item in the menu bar
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = statusItem.button {
            button.title = "🎬"
        }
        
        let menu = NSMenu()
        menu.addItem(withTitle: "Select Video...", action: #selector(selectVideo), keyEquivalent: "o")
        menu.addItem(NSMenuItem.separator())
        menu.addItem(withTitle: "Quit", action: #selector(quit), keyEquivalent: "q")
        
        statusItem.menu = menu
        
        // Listen for screen changes
        NotificationCenter.default.addObserver(self, selector: #selector(setupWindows), name: NSApplication.didChangeScreenParametersNotification, object: nil)
        
        setupWindows()
    }
    
    @objc func setupWindows() {
        // Remove old windows
        for window in windows {
            window.close()
        }
        windows.removeAll()
        
        // Create a window for each screen
        for screen in NSScreen.screens {
            let window = WallpaperWindow(screen: screen)
            if let url = currentVideoURL {
                window.play(url: url)
            }
            windows.append(window)
        }
    }
    
    @objc func selectVideo() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.movie, .video, .mpeg4Movie, .quickTimeMovie]
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.canCreateDirectories = false
        
        // Using NSApp.activate(ignoringOtherApps: true) is necessary because LSUIElement = true apps don't get focus automatically
        NSApp.activate(ignoringOtherApps: true)
        
        if panel.runModal() == .OK {
            if let url = panel.url {
                currentVideoURL = url
                playVideo(url: url)
            }
        }
    }
    
    func playVideo(url: URL) {
        for window in windows {
            window.play(url: url)
        }
    }
    
    @objc func quit() {
        NSApplication.shared.terminate(self)
    }
}
