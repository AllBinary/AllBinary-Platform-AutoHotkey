; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class ReleaseControlledMotionGestureListener extends JObject {
    static jinterfaces := " MotionGestureEventListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_currentMotionGesture := JNull
    f_isMouseGestureOccurring := false
    f_motionGestureCollection := JNull
    f_signed := JNull

    initFields_ReleaseControlledMotionGestureListener() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_currentMotionGesture := TouchMotionGestureFactory.getInstance_0().f_NO_MOTION
        this.f_isMouseGestureOccurring := false
        this.f_motionGestureCollection := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_ReleaseControlledMotionGestureListener_1(l_signed) {
        this.jinit_JObject_0()
        this.initFields_ReleaseControlledMotionGestureListener()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_signed := l_signed
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
    }
    onUpMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onDownMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onLeftMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onRightMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onDiagonalDownRightMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onDiagonalDownLeftMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onDiagonalUpRightMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onDiagonalUpLeftMotionGestureEvent_1(l_ev) {
        this.onMotionGestureEvent_1(l_ev)
    }
    onPressedMotionGestureEvent_1(l_ev) {
        this.f_isMouseGestureOccurring := true
        this.f_currentMotionGesture := TouchMotionGestureFactory.getInstance_0().f_NO_MOTION
        this.onMotionGestureEvent_1(l_ev)
    }
    onScrolledMotionGestureEvent_1(l_motionGestureEvent) {
    }
    released_1(l_ev) {
        try {
            if ((this.f_isMouseGestureOccurring == false)) {
                return
            }
            this.f_isMouseGestureOccurring := false
            this.f_signed.onMotionGestureCompleted_1(this.f_motionGestureCollection)
            this.f_motionGestureCollection.clear_0()
        } catch Any as jcaughtN70005e {
            jcaughtN70005 := JR.caught(jcaughtN70005e)
            if (JR.instanceOf(jcaughtN70005, "Exception")) {
                l_e := jcaughtN70005
            this.f_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_EXCEPTION_LABEL).append_1(StringUtil.getInstance_0().toString_1(l_ev.getMotionGesture_0())).toString_0(), this, "release", l_e)
            } else {
                throw jcaughtN70005
            }
        }
    }
    onMotionGestureEvent_1(l_ev) {
        if ((this.f_isMouseGestureOccurring == false)) {
            return
        }
        l_motionGestureInput := l_ev.getMotionGesture_0()
        if ((JR.eq(l_motionGestureInput, TouchMotionGestureFactory.getInstance_0().f_PRESSED))) {
            this.onPressedMotionGestureEvent_1(l_ev)
        } else if ((JR.eq(l_motionGestureInput, TouchMotionGestureFactory.getInstance_0().f_RELEASED))) {
            this.released_1(l_ev)
        } else {
            if ((!JR.eq(this.f_currentMotionGesture, l_motionGestureInput))) {
                this.f_currentMotionGesture := l_motionGestureInput
                this.f_motionGestureCollection.add_1(l_ev.getMotionGesture_0())
            }
        }
    }
}


