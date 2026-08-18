import QtQuick 2.15
import QtQuick.Window 2.12

Window {
    id: mainWindow
    property var screenWidth: Screen.width
    property var screenHeight: Screen.height
    width: 300
    height: 200
    visible: true
    title: qsTr("Mouse Input Simulator")
    color: "grey"
    Text{
        text: "Press 'Space' to Start/Stop\nPress 'Esc' to Quit"
        font.pixelSize: 18
        horizontalAlignment: Text.AlignHCenter
        anchors.horizontalCenter: parent.horizontalCenter
    }

    Rectangle{
        id: startRect
        width: 100
        height: 100
        color: "black"
        anchors.centerIn: parent
        Text {
            id: startTxt
            text: "Start"
            color: "white"
            anchors.centerIn: parent
            font.pixelSize: 20
        }
        MouseArea{
            id: mousee
            anchors.fill: parent
            onClicked: {
                mainWindow.startStopLogic()
            }
        }
    }
    Shortcut {
        sequence: "Esc"
        onActivated: mainWindow.close()
    }
    Shortcut {
        sequence: "Space"
        onActivated: startStopLogic()
    }
    Timer{
        id: timComp
        running: false
        repeat: true
        interval: 500
        property int mVal: 0
        onTriggered: {
            if(mVal>=(mainWindow.screenWidth-10) || mVal>=(mainWindow.screenHeight-10))
                mVal=0
            movementHandler.mouseMoveAbsolute(++mVal, mVal)
        }
    }
    Component.onCompleted: {
        movementHandler.initFromQml(screenWidth,screenHeight)
    }
    function startStopLogic(){
        if(startTxt.text === "Start"){
            timComp.start()
            startTxt.text = "Stop"
        }
        else if(startTxt.text === "Stop"){
            timComp.stop()
            startTxt.text = "Start"
        }
    }

}
