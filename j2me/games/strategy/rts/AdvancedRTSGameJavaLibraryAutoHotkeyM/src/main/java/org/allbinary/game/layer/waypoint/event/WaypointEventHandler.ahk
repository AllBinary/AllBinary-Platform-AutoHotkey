; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint.event

class WaypointEventHandler extends BasicEventHandler {

    initFields_WaypointEventHandler() {
    }
    jinit_WaypointEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_WaypointEventHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_waypointEventListenerInterface := (l_eventListenerInterface)
        l_waypointEventListenerInterface.onWaypointEvent_1(l_eventObject)
    }
}


