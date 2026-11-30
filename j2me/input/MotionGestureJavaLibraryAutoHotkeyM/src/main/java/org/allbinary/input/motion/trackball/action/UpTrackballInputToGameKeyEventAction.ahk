; Generated Code Do Not Modify
; package org.allbinary.input.motion.trackball.action

class UpTrackballInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UpTrackballInputToGameKeyEventAction")
            return
        UpTrackballInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_UpTrackballInputToGameKeyEventAction() {
    }
    static getInstance_0() {
        if ((JR.eq(UpTrackballInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            UpTrackballInputToGameKeyEventAction.f_instance := UpTrackballInputToGameKeyEventAction().jinit_UpTrackballInputToGameKeyEventAction_0()
        }
        return UpTrackballInputToGameKeyEventAction.f_instance
    }
    jinit_UpTrackballInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Up Action", TrackballMotionGestureFactory.getInstance_0().f_UP, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_UpTrackballInputToGameKeyEventAction()
        return this
    }
}


