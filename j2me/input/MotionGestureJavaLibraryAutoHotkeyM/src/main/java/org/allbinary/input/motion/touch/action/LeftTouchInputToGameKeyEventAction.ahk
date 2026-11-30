; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class LeftTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LeftTouchInputToGameKeyEventAction")
            return
        LeftTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_LeftTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(LeftTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            LeftTouchInputToGameKeyEventAction.f_instance := LeftTouchInputToGameKeyEventAction().jinit_LeftTouchInputToGameKeyEventAction_0()
        }
        return LeftTouchInputToGameKeyEventAction.f_instance
    }
    jinit_LeftTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Left Action", TouchMotionGestureFactory.getInstance_0().f_LEFT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_LeftTouchInputToGameKeyEventAction()
        return this
    }
}


