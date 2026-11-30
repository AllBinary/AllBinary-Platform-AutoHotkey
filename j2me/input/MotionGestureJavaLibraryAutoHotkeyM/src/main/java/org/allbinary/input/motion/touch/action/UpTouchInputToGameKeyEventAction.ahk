; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class UpTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UpTouchInputToGameKeyEventAction")
            return
        UpTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_UpTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(UpTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            UpTouchInputToGameKeyEventAction.f_instance := UpTouchInputToGameKeyEventAction().jinit_UpTouchInputToGameKeyEventAction_0()
        }
        return UpTouchInputToGameKeyEventAction.f_instance
    }
    jinit_UpTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Up Action", TouchMotionGestureFactory.getInstance_0().f_UP, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_UpTouchInputToGameKeyEventAction()
        return this
    }
}


