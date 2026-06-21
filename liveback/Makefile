APP_NAME=LiveBack
BUNDLE=$(APP_NAME).app
MACOS_DIR=$(BUNDLE)/Contents/MacOS
RESOURCES_DIR=$(BUNDLE)/Contents/Resources
DMG_NAME=$(APP_NAME).dmg

SWIFT_FILES=main.swift AppDelegate.swift WallpaperWindow.swift

all: build

build:
	@echo "Building $(APP_NAME)..."
	@mkdir -p $(MACOS_DIR)
	@mkdir -p $(RESOURCES_DIR)
	@swiftc $(SWIFT_FILES) -o $(MACOS_DIR)/$(APP_NAME)
	@cp Info.plist $(BUNDLE)/Contents/
	@echo "Build complete."

dmg: build
	@echo "Creating $(DMG_NAME)..."
	@rm -f $(DMG_NAME)
	@hdiutil create -volname $(APP_NAME) -srcfolder $(BUNDLE) -ov -format UDZO $(DMG_NAME)
	@echo "DMG complete."

clean:
	@rm -rf $(BUNDLE)
	@rm -f $(DMG_NAME)
	@echo "Cleaned up."
