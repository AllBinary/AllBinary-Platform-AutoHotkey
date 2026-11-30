; Generated Code Do Not Modify
; package org.allbinary.input.motion.gyro.action

class DownOrientationInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DownOrientationInputToGameKeyEventAction")
            return
        DownOrientationInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_DownOrientationInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(DownOrientationInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            DownOrientationInputToGameKeyEventAction.f_instance := DownOrientationInputToGameKeyEventAction().jinit_DownOrientationInputToGameKeyEventAction_0()
        }
        return DownOrientationInputToGameKeyEventAction.f_instance
    }
    jinit_DownOrientationInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Down Action", OrientationMotionGestureFactory.getInstance_0().f_DOWN, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_DownOrientationInputToGameKeyEventAction()
        return this
    }
}


