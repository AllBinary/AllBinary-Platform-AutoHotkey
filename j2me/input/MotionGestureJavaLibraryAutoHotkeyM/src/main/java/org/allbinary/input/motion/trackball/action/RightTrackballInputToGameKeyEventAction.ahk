; Generated Code Do Not Modify
; package org.allbinary.input.motion.trackball.action

class RightTrackballInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RightTrackballInputToGameKeyEventAction")
            return
        RightTrackballInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_RightTrackballInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(RightTrackballInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            RightTrackballInputToGameKeyEventAction.f_instance := RightTrackballInputToGameKeyEventAction().jinit_RightTrackballInputToGameKeyEventAction_0()
        }
        return RightTrackballInputToGameKeyEventAction.f_instance
    }
    jinit_RightTrackballInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Right Action", TrackballMotionGestureFactory.getInstance_0().f_RIGHT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_RightTrackballInputToGameKeyEventAction()
        return this
    }
}


