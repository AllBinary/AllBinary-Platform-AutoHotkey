; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class DiagonalUpLeftTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DiagonalUpLeftTouchInputToGameKeyEventAction")
            return
        DiagonalUpLeftTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_DiagonalUpLeftTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(DiagonalUpLeftTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            DiagonalUpLeftTouchInputToGameKeyEventAction.f_instance := DiagonalUpLeftTouchInputToGameKeyEventAction().jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0()
        }
        return DiagonalUpLeftTouchInputToGameKeyEventAction.f_instance
    }
    jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Diagonal Up Left Action", TouchMotionGestureFactory.getInstance_0().f_DIAGONAL_UP_LEFT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_DiagonalUpLeftTouchInputToGameKeyEventAction()
        return this
    }
}


