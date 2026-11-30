; Generated Code Do Not Modify
; package org.allbinary.input.motion.gyro.action

class LeftOrientationInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LeftOrientationInputToGameKeyEventAction")
            return
        LeftOrientationInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_LeftOrientationInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(LeftOrientationInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            LeftOrientationInputToGameKeyEventAction.f_instance := LeftOrientationInputToGameKeyEventAction().jinit_LeftOrientationInputToGameKeyEventAction_0()
        }
        return LeftOrientationInputToGameKeyEventAction.f_instance
    }
    jinit_LeftOrientationInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Left Action", OrientationMotionGestureFactory.getInstance_0().f_LEFT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_LeftOrientationInputToGameKeyEventAction()
        return this
    }
}


