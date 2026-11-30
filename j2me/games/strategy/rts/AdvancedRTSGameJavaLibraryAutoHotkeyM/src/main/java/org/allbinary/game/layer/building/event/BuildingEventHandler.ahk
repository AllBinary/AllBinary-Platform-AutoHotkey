; Generated Code Do Not Modify
; package org.allbinary.game.layer.building.event

class BuildingEventHandler extends BasicEventHandler {
    static f_eventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "BuildingEventHandler")
            return
        BuildingEventHandler.f_eventHandler := BuildingEventHandler().jinit_BuildingEventHandler_0()
    }

    initFields_BuildingEventHandler() {
    }
    jinit_BuildingEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_BuildingEventHandler()
        return this
    }
    static getInstance_0() {
        return BuildingEventHandler.f_eventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_buildingEventListenerInterface := (l_eventListenerInterface)
        l_buildingEventListenerInterface.onBuildingEvent_1(l_eventObject)
    }
}


