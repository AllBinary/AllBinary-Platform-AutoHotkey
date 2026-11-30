; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class DiagonalUpRightTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DiagonalUpRightTouchInputToGameKeyEventAction")
            return
        DiagonalUpRightTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_DiagonalUpRightTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(DiagonalUpRightTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            DiagonalUpRightTouchInputToGameKeyEventAction.f_instance := DiagonalUpRightTouchInputToGameKeyEventAction().jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0()
        }
        return DiagonalUpRightTouchInputToGameKeyEventAction.f_instance
    }
    jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Diagonal Up Right Action", TouchMotionGestureFactory.getInstance_0().f_DIAGONAL_UP_RIGHT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_DiagonalUpRightTouchInputToGameKeyEventAction()
        return this
    }
}


