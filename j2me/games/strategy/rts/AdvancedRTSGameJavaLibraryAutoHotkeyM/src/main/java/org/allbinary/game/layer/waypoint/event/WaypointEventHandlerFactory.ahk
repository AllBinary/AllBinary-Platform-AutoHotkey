; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint.event

class WaypointEventHandlerFactory extends JObject {
    static f_eventHandlerArray := JNull

    static __New() {
        if (this.Prototype.__Class != "WaypointEventHandlerFactory")
            return
        WaypointEventHandlerFactory.f_eventHandlerArray := [WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0(), WaypointEventHandler().jinit_WaypointEventHandler_0()]
    }

    initFields_WaypointEventHandlerFactory() {
    }

    jinit_WaypointEventHandlerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_WaypointEventHandlerFactory()
        return this
    }
    static getInstance_1(l_groupInterface) {
        l_groupId := l_groupInterface.getGroupId_0()
        return WaypointEventHandlerFactory.f_eventHandlerArray[l_groupId + 1]
    }
    static removeAll_0() {
        l_index := JR.i32(WaypointEventHandlerFactory.f_eventHandlerArray.Length - 1)
        jforN67900 := true
        while ((jforN67900 ? (jforN67900 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            WaypointEventHandlerFactory.f_eventHandlerArray[l_index + 1].removeAllListeners_0()
        }
    }
}


