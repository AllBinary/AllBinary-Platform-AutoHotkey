; Generated Code Do Not Modify
; package org.allbinary.animation

class AnimationEventHandler extends BasicEventHandler {
    static f_eventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "AnimationEventHandler")
            return
        AnimationEventHandler.f_eventHandler := AnimationEventHandler().jinit_AnimationEventHandler_0()
    }

    initFields_AnimationEventHandler() {
    }
    jinit_AnimationEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_AnimationEventHandler()
        return this
    }
    static getInstance_0() {
        return AnimationEventHandler.f_eventHandler
    }
}


