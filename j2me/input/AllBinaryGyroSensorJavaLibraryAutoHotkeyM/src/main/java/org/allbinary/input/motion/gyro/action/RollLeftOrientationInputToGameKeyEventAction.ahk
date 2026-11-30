; Generated Code Do Not Modify
; package org.allbinary.input.motion.gyro.action

class RollLeftOrientationInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RollLeftOrientationInputToGameKeyEventAction")
            return
        RollLeftOrientationInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_RollLeftOrientationInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(RollLeftOrientationInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            RollLeftOrientationInputToGameKeyEventAction.f_instance := RollLeftOrientationInputToGameKeyEventAction().jinit_RollLeftOrientationInputToGameKeyEventAction_0()
        }
        return RollLeftOrientationInputToGameKeyEventAction.f_instance
    }
    jinit_RollLeftOrientationInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Roll Left Action", OrientationMotionGestureFactory.getInstance_0().f_ROLL_LEFT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_RollLeftOrientationInputToGameKeyEventAction()
        return this
    }
}


