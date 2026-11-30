; Generated Code Do Not Modify
; package org.allbinary.input.motion.gyro.action

class UpOrientationInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UpOrientationInputToGameKeyEventAction")
            return
        UpOrientationInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_UpOrientationInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(UpOrientationInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            UpOrientationInputToGameKeyEventAction.f_instance := UpOrientationInputToGameKeyEventAction().jinit_UpOrientationInputToGameKeyEventAction_0()
        }
        return UpOrientationInputToGameKeyEventAction.f_instance
    }
    jinit_UpOrientationInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Up Action", OrientationMotionGestureFactory.getInstance_0().f_UP, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_UpOrientationInputToGameKeyEventAction()
        return this
    }
}


