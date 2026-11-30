; Generated Code Do Not Modify
; package org.allbinary.game.layer.building.event

class LocalPlayerBuildingEventHandler extends BasicEventHandler {
    static f_eventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "LocalPlayerBuildingEventHandler")
            return
        LocalPlayerBuildingEventHandler.f_eventHandler := LocalPlayerBuildingEventHandler().jinit_LocalPlayerBuildingEventHandler_0()
    }

    initFields_LocalPlayerBuildingEventHandler() {
    }
    jinit_LocalPlayerBuildingEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_LocalPlayerBuildingEventHandler()
        return this
    }
    static getInstance_0() {
        return LocalPlayerBuildingEventHandler.f_eventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_buildingEventListenerInterface := (l_eventListenerInterface)
        l_buildingEventListenerInterface.onBuildingEvent_1(l_eventObject)
    }
}


