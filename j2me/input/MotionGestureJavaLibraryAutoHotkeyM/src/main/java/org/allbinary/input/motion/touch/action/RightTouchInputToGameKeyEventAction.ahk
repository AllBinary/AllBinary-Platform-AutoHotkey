; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class RightTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RightTouchInputToGameKeyEventAction")
            return
        RightTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_RightTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(RightTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            RightTouchInputToGameKeyEventAction.f_instance := RightTouchInputToGameKeyEventAction().jinit_RightTouchInputToGameKeyEventAction_0()
        }
        return RightTouchInputToGameKeyEventAction.f_instance
    }
    jinit_RightTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Right Action", TouchMotionGestureFactory.getInstance_0().f_RIGHT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_RightTouchInputToGameKeyEventAction()
        return this
    }
}


