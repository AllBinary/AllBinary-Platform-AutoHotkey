; Generated Code Do Not Modify
; package org.allbinary.android.input.motion.api5

class GameInputMotionEventProcessorAPI5 extends BaseGameInputMotionEventProcessor {
    f_logUtil := JNull
    f_displayInfo := JNull
    f_motionRecognizerArray := JNull
    f_TOTAL_MINUS_ONE := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInputMotionEventProcessorAPI5")
            return
        GameInputMotionEventProcessorAPI5.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameInputMotionEventProcessorAPI5() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
    }
    static getInstance_0() {
        if ((JR.eq(GameInputMotionEventProcessorAPI5.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameInputMotionEventProcessorAPI5.f_instance := GameInputMotionEventProcessorAPI5().jinit_GameInputMotionEventProcessorAPI5_0()
        }
        return GameInputMotionEventProcessorAPI5.f_instance
    }
    jinit_GameInputMotionEventProcessorAPI5_0() {
        this.jinit_BaseGameInputMotionEventProcessor_0()
        this.initFields_GameInputMotionEventProcessorAPI5()
        l_size := GameInputMotionInfoAPI5.getInstance_0().f_MAX_POINTERS
        this.f_motionRecognizerArray := JR.newArray(l_size, JNull)
        this.f_TOTAL_MINUS_ONE := l_size
        l_index := 0
        jforN69634 := true
        while ((jforN69634 ? (jforN69634 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_motionRecognizerArray[l_index + 1] := AllMotionRecognizer().jinit_AllMotionRecognizer_0()
        }
        return this
    }
    isValid_1(l_pointerId) {
        if ((l_pointerId > this.f_TOTAL_MINUS_ONE)) {
            l_message := "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
            ForcedLogUtil.log_2((l_message . JR.str(l_pointerId)), this)
            return false
        } else {
            return true
        }
    }
    process_1(l_motionEvent) {
        try {
            l_action := l_motionEvent.getAction_0()
            l_total := this.f_motionRecognizerArray.Length
            if ((l_total > l_motionEvent.getPointerCount_0())) {
                l_total := l_motionEvent.getPointerCount_0()
            } else {
                l_message := "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
                ForcedLogUtil.log_2((l_message . JR.str(l_motionEvent.getPointerCount_0())), this)
            }
            l_totalMinusOne := JR.i32(l_total - 1)
            if ((JR.eq(l_action, MotionEvent.f_ACTION_DOWN))) {
                l_pointerIndex := l_totalMinusOne
                jforN71579 := true
                while ((jforN71579 ? (jforN71579 := false, true) : (l_pointerIndex--, true)) && ((l_pointerIndex >= 0))) {
                    l_pointerId := l_motionEvent.getPointerId_1(l_pointerIndex)
                    if (this.isValid_1(l_pointerId)) {
                        l_scalableListener := this.f_displayInfo.getScalableListener_0()
                        l_x := JR.d2i((JR.fdiv(((l_motionEvent.getX_1(l_pointerIndex) - this.f_displayInfo.getLeft_0())), l_scalableListener.getRatio_1(this.f_displayInfo.getRatio_0()))))
                        l_y := JR.d2i((JR.fdiv(((l_motionEvent.getY_1(l_pointerIndex) - this.f_displayInfo.getTop_0())), l_scalableListener.getRatio_1(this.f_displayInfo.getRatio_0()))))
                        this.f_motionRecognizerArray[l_pointerId + 1].processStartMotionEvent_4(l_x, l_y, l_motionEvent.getDeviceId_0(), 0)
                    }
                }
            } else if (((JR.eq(l_action, MotionEvent.f_ACTION_UP)) || (JR.eq(l_action, MotionEvent.f_ACTION_CANCEL)))) {
                l_pointerIndex := l_totalMinusOne
                jforN70992 := true
                while ((jforN70992 ? (jforN70992 := false, true) : (l_pointerIndex--, true)) && ((l_pointerIndex >= 0))) {
                    l_pointerId := l_motionEvent.getPointerId_1(l_pointerIndex)
                    if (this.isValid_1(l_pointerId)) {
                        l_scalableListener := this.f_displayInfo.getScalableListener_0()
                        l_x := JR.d2i((JR.fdiv(((l_motionEvent.getX_1(l_pointerIndex) - this.f_displayInfo.getLeft_0())), l_scalableListener.getRatio_1(this.f_displayInfo.getRatio_0()))))
                        l_y := JR.d2i((JR.fdiv(((l_motionEvent.getY_1(l_pointerIndex) - this.f_displayInfo.getTop_0())), l_scalableListener.getRatio_1(this.f_displayInfo.getRatio_0()))))
                        this.f_motionRecognizerArray[l_pointerId + 1].processEndMotionEvent_4(l_x, l_y, l_motionEvent.getDeviceId_0(), 0)
                    }
                }
            } else if ((JR.eq(l_action, MotionEvent.f_ACTION_MOVE))) {
                l_pointerIndex := l_totalMinusOne
                jforN70413 := true
                while ((jforN70413 ? (jforN70413 := false, true) : (l_pointerIndex--, true)) && ((l_pointerIndex >= 0))) {
                    l_pointerId := l_motionEvent.getPointerId_1(l_pointerIndex)
                    if (this.isValid_1(l_pointerId)) {
                        l_scalableListener := this.f_displayInfo.getScalableListener_0()
                        l_x := JR.d2i((JR.fdiv(((l_motionEvent.getX_1(l_pointerIndex) - this.f_displayInfo.getLeft_0())), l_scalableListener.getRatio_1(this.f_displayInfo.getRatio_0()))))
                        l_y := JR.d2i((JR.fdiv(((l_motionEvent.getY_1(l_pointerIndex) - this.f_displayInfo.getTop_0())), l_scalableListener.getRatio_1(this.f_displayInfo.getRatio_0()))))
                        this.f_motionRecognizerArray[l_pointerId + 1].processDraggedMotionEvent_4(l_x, l_y, l_motionEvent.getDeviceId_0(), 0)
                    }
                }
            }
        } catch Any as jcaughtN69965e {
            jcaughtN69965 := JR.caught(jcaughtN69965e)
            if (JR.instanceOf(jcaughtN69965, "Exception")) {
                l_e := jcaughtN69965
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN69965
            }
        }
    }
}


