; Generated Code Do Not Modify
; package org.allbinary.game.layer.capital.event

class CapitalEventHandler extends BasicEventHandler {

    initFields_CapitalEventHandler() {
    }
    jinit_CapitalEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_CapitalEventHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_capitalEventListenerInterface := (l_eventListenerInterface)
        l_capitalEventListenerInterface.onCapitalChangeEvent_1(l_eventObject)
    }
}


