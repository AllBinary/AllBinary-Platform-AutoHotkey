; Generated Code Do Not Modify
; package org.allbinary.input.motion.trackball.action

class LeftTrackballInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LeftTrackballInputToGameKeyEventAction")
            return
        LeftTrackballInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_LeftTrackballInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(LeftTrackballInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            LeftTrackballInputToGameKeyEventAction.f_instance := LeftTrackballInputToGameKeyEventAction().jinit_LeftTrackballInputToGameKeyEventAction_0()
        }
        return LeftTrackballInputToGameKeyEventAction.f_instance
    }
    jinit_LeftTrackballInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Left Action", TrackballMotionGestureFactory.getInstance_0().f_LEFT, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_LeftTrackballInputToGameKeyEventAction()
        return this
    }
}


