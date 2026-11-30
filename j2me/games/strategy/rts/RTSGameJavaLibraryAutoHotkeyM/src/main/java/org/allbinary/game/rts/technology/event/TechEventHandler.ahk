; Generated Code Do Not Modify
; package org.allbinary.game.rts.technology.event

class TechEventHandler extends BasicEventHandler {
    static f_eventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "TechEventHandler")
            return
        TechEventHandler.f_eventHandler := TechEventHandler().jinit_TechEventHandler_0()
    }

    initFields_TechEventHandler() {
    }
    jinit_TechEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_TechEventHandler()
        return this
    }
    static getInstance_0() {
        return TechEventHandler.f_eventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_techEventListenerInterface := (l_eventListenerInterface)
        l_techEventListenerInterface.onTechEvent_1(l_eventObject)
    }
}


