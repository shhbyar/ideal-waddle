import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root
    
    // Hide the standard widget background box entirely
    Plasmoid.backgroundHints: "Plasmoid.NoBackground"
    // Set the default desktop widget sizing rules
    width: 300
    height: 300
    Layout.minimumWidth: 100
    Layout.minimumHeight: 100

    Image {
        id: albumArt
        anchors.fill: parent

        cache: false
        
        // Match the file path where your player script saves the artwork
        source: "file:///tmp/cover_file.jpg"
        
        // Sets your preferred opacity smoothly
        opacity: 0.65
        
        // Keeps the layout clean if aspect ratio varies
        fillMode: Image.PreserveAspectCrop
        smooth: true

        // Simple timer to check for image updates every second
        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                // Changing the source path string slightly forces QML to bypass internal caching
                var oldSource = albumArt.source
                albumArt.source = ""
                albumArt.source = oldSource
            }
        }
    }
}
