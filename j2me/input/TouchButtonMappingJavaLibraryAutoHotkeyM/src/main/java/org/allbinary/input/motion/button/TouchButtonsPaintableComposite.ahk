; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonsPaintableComposite extends ProcessPaintable {
    static jinterfaces := " CompleteMotionGestureInputEventListenerInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_inputMappingInterface := JNull
    f_touchButtonsPaintable := JNull
    f_timeHelper := JNull
    f_released := false
    f_METHOD_NAME := JNull
    f_RELEASE := JNull
    f_FAST_REPEAT := JNull
    f_IGNORE := JNull

    initFields_TouchButtonsPaintableComposite() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(250)
        this.f_released := true
        this.f_METHOD_NAME := "onCompleteMotionGestureInputEvent"
        this.f_RELEASE := "Ignoring: MotionGestureInput Release"
        this.f_FAST_REPEAT := "Ignoring: MotionGestureInput Repeated To Quickly"
        this.f_IGNORE := "Ignoring: Until Released"
    }
    jinit_TouchButtonsPaintableComposite_2(l_inputMappingInterface, l_basicColor) {
        this.jinit_ProcessPaintable_0()
        this.initFields_TouchButtonsPaintableComposite()
        this.f_inputMappingInterface := l_inputMappingInterface
        CompleteMotionGestureInputEventHandler.getInstance_0().addListenerInterface_1(this)
        this.f_touchButtonsPaintable := TouchButtonsMappingPaintable().jinit_TouchButtonsMappingPaintable_1(l_basicColor)
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onCompleteMotionGestureInputEvent_1(l_completeMotionGestureInputEvent) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "onCompleteMotionGestureInputEvent")
            l_touchMotionGestureFactory := TouchMotionGestureFactory.getInstance_0()
            l_gameKeyCompleteMotionGestureInputEvent := l_completeMotionGestureInputEvent
            l_gameKey := l_gameKeyCompleteMotionGestureInputEvent.getGameKey_0()
            l_motionGestureInput := l_completeMotionGestureInputEvent.getMotionGestureInput_0()
            if ((JR.eq(l_motionGestureInput, l_touchMotionGestureFactory.f_RELEASED))) {
                this.f_logUtil.putF_3(this.f_RELEASE, this, this.f_METHOD_NAME)
                this.f_released := true
                return
            }
            if (((JR.eq(l_motionGestureInput, TouchMotionGestureFactory.getInstance_0().f_NO_MOTION)) && (!this.f_timeHelper.isTimeTNT_0()))) {
                this.f_logUtil.putF_3(this.f_FAST_REPEAT, this, this.f_METHOD_NAME)
                return
            }
            if ((!this.f_released)) {
                this.f_logUtil.putF_3(this.f_IGNORE, this, this.f_METHOD_NAME)
                return
            }
            this.f_released := false
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("GameKey: ").append_1(StringUtil.getInstance_0().toString_1(l_gameKey)).append_1(" MotionGestureInput: ").append_1(StringUtil.getInstance_0().toString_1(l_motionGestureInput)).toString_0(), this, this.f_METHOD_NAME)
            this.f_inputMappingInterface.processInputMapping_2(l_gameKey, l_motionGestureInput)
        } catch Any as jcaughtN70179e {
            jcaughtN70179 := JR.caught(jcaughtN70179e)
            if (JR.instanceOf(jcaughtN70179, "Exception")) {
                l_e := jcaughtN70179
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_METHOD_NAME, l_e)
            } else {
                throw jcaughtN70179
            }
        }
    }
    process_0() {
        CompleteMotionGestureInputEventHandler.getInstance_0().removeListener_1(this)
    }
}


