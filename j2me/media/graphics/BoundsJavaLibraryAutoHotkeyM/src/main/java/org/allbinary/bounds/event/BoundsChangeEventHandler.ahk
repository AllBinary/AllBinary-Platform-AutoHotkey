; Generated Code Do Not Modify
; package org.allbinary.bounds.event

class BoundsChangeEventHandler extends BasicEventHandler {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "BoundsChangeEventHandler")
            return
        BoundsChangeEventHandler.f_SINGLETON := BoundsChangeEventHandler().jinit_BoundsChangeEventHandler_0()
    }

    initFields_BoundsChangeEventHandler() {
    }
    jinit_BoundsChangeEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_BoundsChangeEventHandler()
        return this
    }
    static getInstance_0() {
        return BoundsChangeEventHandler.f_SINGLETON
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_boundsChangeEventListener := l_eventListenerInterface
        l_boundsChangeEventListener.onBoundsChangeEvent_1(l_eventObject)
    }
}


