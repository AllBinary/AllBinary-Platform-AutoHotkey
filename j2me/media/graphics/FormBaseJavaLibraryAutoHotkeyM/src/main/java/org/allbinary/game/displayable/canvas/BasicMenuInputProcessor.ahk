; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class BasicMenuInputProcessor extends PlayerGameInput {
    static jinterfaces := " BaseMotionGestureEventListener "
    f_motionGestureEventList := JNull
    f_canvas := JNull

    initFields_BasicMenuInputProcessor() {
        this.f_motionGestureEventList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_canvas := NullCanvas.f_NULL_CANVAS
    }
    jinit_BasicMenuInputProcessor_3(l_gameKeyEventList, l_playerInputId, l_gameCanvas) {
        this.jinit_PlayerGameInput_3(l_gameKeyEventList, BasicArrayListD().jinit_BasicArrayListD_0(), l_playerInputId)
        this.initFields_BasicMenuInputProcessor()
        this.f_canvas := l_gameCanvas
        return this
    }
    onMotionGestureEvent_1(l_motionGestureEvent) {
        this.f_motionGestureEventList.add_1(l_motionGestureEvent)
    }
    onScrolledMotionGestureEvent_1(l_motionGestureEvent) {
    }
    setCanvas_1(l_canvas) {
        this.f_canvas := l_canvas
    }
    getCanvas_0() {
        return this.f_canvas
    }
    processInputList_0() {
        return JR.i32(-(1))
    }
}


