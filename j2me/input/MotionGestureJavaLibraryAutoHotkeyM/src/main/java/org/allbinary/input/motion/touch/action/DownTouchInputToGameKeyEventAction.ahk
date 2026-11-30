; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class DownTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DownTouchInputToGameKeyEventAction")
            return
        DownTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_DownTouchInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(DownTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            DownTouchInputToGameKeyEventAction.f_instance := DownTouchInputToGameKeyEventAction().jinit_DownTouchInputToGameKeyEventAction_0()
        }
        return DownTouchInputToGameKeyEventAction.f_instance
    }
    jinit_DownTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Down Action", TouchMotionGestureFactory.getInstance_0().f_DOWN, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_DownTouchInputToGameKeyEventAction()
        return this
    }
}


