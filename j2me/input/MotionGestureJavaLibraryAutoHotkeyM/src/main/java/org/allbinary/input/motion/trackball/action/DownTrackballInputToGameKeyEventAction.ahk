; Generated Code Do Not Modify
; package org.allbinary.input.motion.trackball.action

class DownTrackballInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DownTrackballInputToGameKeyEventAction")
            return
        DownTrackballInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_DownTrackballInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(DownTrackballInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            DownTrackballInputToGameKeyEventAction.f_instance := DownTrackballInputToGameKeyEventAction().jinit_DownTrackballInputToGameKeyEventAction_0()
        }
        return DownTrackballInputToGameKeyEventAction.f_instance
    }
    jinit_DownTrackballInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Down Action", TrackballMotionGestureFactory.getInstance_0().f_DOWN, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_DownTrackballInputToGameKeyEventAction()
        return this
    }
}


