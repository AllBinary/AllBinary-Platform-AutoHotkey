; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.event

class LastDisplayChangeEventHandler extends BasicEventHandler {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "LastDisplayChangeEventHandler")
            return
        LastDisplayChangeEventHandler.f_SINGLETON := LastDisplayChangeEventHandler().jinit_LastDisplayChangeEventHandler_0()
    }

    initFields_LastDisplayChangeEventHandler() {
    }
    static getInstance_0() {
        return LastDisplayChangeEventHandler.f_SINGLETON
    }
    jinit_LastDisplayChangeEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_LastDisplayChangeEventHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_displayChangeEventListener := (l_eventListenerInterface)
        l_displayChangeEventListener.onDisplayChangeEvent_1(l_eventObject)
    }
}


