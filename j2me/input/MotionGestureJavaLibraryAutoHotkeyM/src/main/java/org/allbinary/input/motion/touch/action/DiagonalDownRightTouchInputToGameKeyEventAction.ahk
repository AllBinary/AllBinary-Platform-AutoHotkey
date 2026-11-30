; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class DiagonalDownRightTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DiagonalDownRightTouchInputToGameKeyEventAction")
            return
        DiagonalDownRightTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_DiagonalDownRightTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(DiagonalDownRightTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            DiagonalDownRightTouchInputToGameKeyEventAction.f_instance := DiagonalDownRightTouchInputToGameKeyEventAction().jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0()
        }
        return DiagonalDownRightTouchInputToGameKeyEventAction.f_instance
    }
    jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Diagonal Down Right Action", TouchMotionGestureFactory.getInstance_0().f_DIAGONAL_DOWN_RIGHT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_DiagonalDownRightTouchInputToGameKeyEventAction()
        return this
    }
}


