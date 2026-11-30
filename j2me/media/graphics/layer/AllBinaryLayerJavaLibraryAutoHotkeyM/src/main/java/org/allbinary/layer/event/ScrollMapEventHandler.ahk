; Generated Code Do Not Modify
; package org.allbinary.layer.event

class ScrollMapEventHandler extends BasicEventHandler {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "ScrollMapEventHandler")
            return
        ScrollMapEventHandler.f_SINGLETON := ScrollMapEventHandler().jinit_ScrollMapEventHandler_0()
    }

    initFields_ScrollMapEventHandler() {
    }
    jinit_ScrollMapEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_ScrollMapEventHandler()
        return this
    }
    static getInstance_0() {
        return ScrollMapEventHandler.f_SINGLETON
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_scrollMapEventListenerInterface := (l_eventListenerInterface)
        l_scrollMapEventListenerInterface.onMoveEvent_1(l_eventObject)
    }
}


