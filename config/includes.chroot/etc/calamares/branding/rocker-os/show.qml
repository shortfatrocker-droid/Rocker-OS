import QtQuick 2.0
import calamares.slideshow 1.0

Presentation {
    Slide {
        Image {
            source: "welcome.png"
            anchors.centerIn: parent
            width: parent.width * 0.7
            fillMode: Image.PreserveAspectFit
        }
    }
}
