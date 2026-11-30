; Generated Code Do Not Modify
; package org.allbinary.game.tracking

class TrackingEventHandler extends BasicEventHandler {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TrackingEventHandler")
            return
        TrackingEventHandler.f_instance := TrackingEventHandler().jinit_TrackingEventHandler_0()
    }

    initFields_TrackingEventHandler() {
    }
    static getInstance_0() {
        return TrackingEventHandler.f_instance
    }
    jinit_TrackingEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_TrackingEventHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_trackingEventListenerInterface := l_eventListenerInterface
        l_trackingEventListenerInterface.onMovement_1(l_eventObject)
    }
}


