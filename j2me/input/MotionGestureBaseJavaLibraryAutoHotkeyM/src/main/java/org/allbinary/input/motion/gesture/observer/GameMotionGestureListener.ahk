; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class GameMotionGestureListener extends JObject {
    static jinterfaces := " MotionGestureEventListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_motionGestureCollection := JNull
    f_touchGestureCollection := JNull
    f_signed := JNull

    initFields_GameMotionGestureListener() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_motionGestureCollection := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_touchGestureCollection := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_GameMotionGestureListener_1(l_signed) {
        this.jinit_JObject_0()
        this.initFields_GameMotionGestureListener()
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
        this.f_touchGestureCollection.add_1(l_ev.getMotionGesture_0())
    }
    released_1(l_ev) {
        try {
            this.f_touchGestureCollection.add_1(l_ev.getMotionGesture_0())
            this.f_signed.onMotionGestureCompleted_1(this.f_touchGestureCollection)
            this.f_touchGestureCollection.clear_0()
        } catch Any as jcaughtN69853e {
            jcaughtN69853 := JR.caught(jcaughtN69853e)
            if (JR.instanceOf(jcaughtN69853, "Exception")) {
                l_e := jcaughtN69853
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_commonStrings.f_EXCEPTION_LABEL)
            l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_ev.getMotionGesture_0()))
            this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, "release", l_e)
            } else {
                throw jcaughtN69853
            }
        }
    }
    onScrolledMotionGestureEvent_1(l_motionGestureEvent) {
    }
    onMotionGestureEvent_1(l_ev) {
        try {
            l_motionGestureInput := l_ev.getMotionGesture_0()
            if ((JR.eq(l_motionGestureInput, TouchMotionGestureFactory.getInstance_0().f_PRESSED))) {
                this.onPressedMotionGestureEvent_1(l_ev)
            } else if ((JR.eq(l_motionGestureInput, TouchMotionGestureFactory.getInstance_0().f_RELEASED))) {
                this.released_1(l_ev)
            } else {
                this.f_motionGestureCollection.add_1(l_motionGestureInput)
                this.f_signed.onMotionGestureCompleted_1(this.f_motionGestureCollection)
                this.f_motionGestureCollection.clear_0()
                this.f_touchGestureCollection.clear_0()
            }
        } catch Any as jcaughtN70322e {
            jcaughtN70322 := JR.caught(jcaughtN70322e)
            if (JR.instanceOf(jcaughtN70322, "Exception")) {
                l_e := jcaughtN70322
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_commonStrings.f_EXCEPTION_LABEL)
            l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_ev.getMotionGesture_0()))
            this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, "onMotionGestureEvent", l_e)
            } else {
                throw jcaughtN70322
            }
        }
    }
}


