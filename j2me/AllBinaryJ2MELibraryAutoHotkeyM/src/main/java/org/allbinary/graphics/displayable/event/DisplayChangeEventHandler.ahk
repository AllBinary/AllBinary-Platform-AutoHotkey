; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.event

class DisplayChangeEventHandler extends BasicEventHandler {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "DisplayChangeEventHandler")
            return
        DisplayChangeEventHandler.f_SINGLETON := DisplayChangeEventHandler().jinit_DisplayChangeEventHandler_0()
    }

    initFields_DisplayChangeEventHandler() {
    }
    static getInstance_0() {
        return DisplayChangeEventHandler.f_SINGLETON
    }
    jinit_DisplayChangeEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_DisplayChangeEventHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_displayChangeEventListener := (l_eventListenerInterface)
        l_displayChangeEventListener.onDisplayChangeEvent_1(l_eventObject)
    }
}


