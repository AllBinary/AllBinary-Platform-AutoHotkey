; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class TrackballGameInputMotionEventProcessor extends MotionEventProcessor {
    f_logUtil := JNull
    f_listener := JNull
    f_commonStrings := JNull
    static f_PROCESSOR := JNull

    static __New() {
        if (this.Prototype.__Class != "TrackballGameInputMotionEventProcessor")
            return
        TrackballGameInputMotionEventProcessor.f_PROCESSOR := TrackballGameInputMotionEventProcessor().jinit_TrackballGameInputMotionEventProcessor_0()
    }

    initFields_TrackballGameInputMotionEventProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_listener := SingleKeyPressGameKeyFromMotionGestureEventListener().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    static getInstance_0() {
        return TrackballGameInputMotionEventProcessor.f_PROCESSOR
    }
    jinit_TrackballGameInputMotionEventProcessor_0() {
        this.jinit_MotionEventProcessor_0()
        this.initFields_TrackballGameInputMotionEventProcessor()
        return this
    }
    process_1(l_motionEvent) {
        try {
            l_x := l_motionEvent.getX_0()
            l_y := l_motionEvent.getY_0()
            if ((l_x < 0.0)) {
                this.f_listener.onCompleteMotionGestureInputEvent_1(LeftTrackballInputToGameKeyEventAction.getInstance_0())
            } else if ((l_x > 0.0)) {
                this.f_listener.onCompleteMotionGestureInputEvent_1(RightTrackballInputToGameKeyEventAction.getInstance_0())
            }
            if ((l_y < 0.0)) {
                this.f_listener.onCompleteMotionGestureInputEvent_1(UpTrackballInputToGameKeyEventAction.getInstance_0())
            } else if ((l_y > 0.0)) {
                this.f_listener.onCompleteMotionGestureInputEvent_1(DownTrackballInputToGameKeyEventAction.getInstance_0())
            }
        } catch Any as jcaughtN68677e {
            jcaughtN68677 := JR.caught(jcaughtN68677e)
            if (JR.instanceOf(jcaughtN68677, "Exception")) {
                l_e := jcaughtN68677
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN68677
            }
        }
    }
}


