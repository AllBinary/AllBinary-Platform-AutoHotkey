; Generated Code Do Not Modify
; package org.allbinary.game.tracking

class TrackingEventFactory extends JObject {
    static jinterfaces := " AllBinaryEventObjectFactoryInterface "

    initFields_TrackingEventFactory() {
    }
    jinit_TrackingEventFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TrackingEventFactory()
        return this
    }
    getInstance_0() {
        return TrackingEvent().jinit_TrackingEvent_1(TrackingEventHandler.getInstance_0())
    }
}


