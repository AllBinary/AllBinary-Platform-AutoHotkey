; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class NoMenuInputProcessor extends BasicMenuInputProcessor {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NoMenuInputProcessor")
            return
        NoMenuInputProcessor.f_SINGLETON := NoMenuInputProcessor().jinit_NoMenuInputProcessor_0()
    }

    initFields_NoMenuInputProcessor() {
    }
    static getInstance_0() {
        return NoMenuInputProcessor.f_SINGLETON
    }
    jinit_NoMenuInputProcessor_0() {
        this.jinit_BasicMenuInputProcessor_3(BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), JR.i32(-(1)), NullCanvas.f_NULL_CANVAS)
        this.initFields_NoMenuInputProcessor()
        return this
    }
    onDownGameKeyEvent_1(l_gameKeyEvent) {
    }
    onUpGameKeyEvent_1(l_gameKeyEvent) {
    }
    onMotionGestureEvent_1(l_motionGestureEvent) {
    }
}


