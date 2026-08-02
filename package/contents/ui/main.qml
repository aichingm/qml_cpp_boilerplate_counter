import QtQuick
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.plasmoid

import site.someones.qml_cpp_boilerplate_counter as Backend

PlasmoidItem {
    id: widget

    fullRepresentation: PlasmaComponents.Button {
        text: counter.value

        onClicked: counter.increment()
    }

    Backend.Counter {
        id: counter

        value: 0
    }
}
