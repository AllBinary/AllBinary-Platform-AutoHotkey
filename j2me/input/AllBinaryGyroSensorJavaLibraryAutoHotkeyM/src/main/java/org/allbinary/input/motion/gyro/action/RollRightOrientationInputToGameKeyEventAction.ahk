; Generated Code Do Not Modify
; package org.allbinary.input.motion.gyro.action

class RollRightOrientationInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RollRightOrientationInputToGameKeyEventAction")
            return
        RollRightOrientationInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_RollRightOrientationInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(RollRightOrientationInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            RollRightOrientationInputToGameKeyEventAction.f_instance := RollRightOrientationInputToGameKeyEventAction().jinit_RollRightOrientationInputToGameKeyEventAction_0()
        }
        return RollRightOrientationInputToGameKeyEventAction.f_instance
    }
    jinit_RollRightOrientationInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Roll Right Action", OrientationMotionGestureFactory.getInstance_0().f_ROLL_RIGHT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_RollRightOrientationInputToGameKeyEventAction()
        return this
    }
}


