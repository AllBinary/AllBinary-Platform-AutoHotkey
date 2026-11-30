; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class DiagonalDownLeftTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DiagonalDownLeftTouchInputToGameKeyEventAction")
            return
        DiagonalDownLeftTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_DiagonalDownLeftTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(DiagonalDownLeftTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            DiagonalDownLeftTouchInputToGameKeyEventAction.f_instance := DiagonalDownLeftTouchInputToGameKeyEventAction().jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0()
        }
        return DiagonalDownLeftTouchInputToGameKeyEventAction.f_instance
    }
    jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Diagonal Down Left Action", TouchMotionGestureFactory.getInstance_0().f_DIAGONAL_DOWN_LEFT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_DiagonalDownLeftTouchInputToGameKeyEventAction()
        return this
    }
}


