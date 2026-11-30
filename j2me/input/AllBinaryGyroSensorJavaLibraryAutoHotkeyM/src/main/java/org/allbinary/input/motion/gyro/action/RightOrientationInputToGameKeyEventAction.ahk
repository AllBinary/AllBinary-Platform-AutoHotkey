; Generated Code Do Not Modify
; package org.allbinary.input.motion.gyro.action

class RightOrientationInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RightOrientationInputToGameKeyEventAction")
            return
        RightOrientationInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_RightOrientationInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(RightOrientationInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            RightOrientationInputToGameKeyEventAction.f_instance := RightOrientationInputToGameKeyEventAction().jinit_RightOrientationInputToGameKeyEventAction_0()
        }
        return RightOrientationInputToGameKeyEventAction.f_instance
    }
    jinit_RightOrientationInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Right Action", OrientationMotionGestureFactory.getInstance_0().f_RIGHT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_RightOrientationInputToGameKeyEventAction()
        return this
    }
}


