; Generated Code Do Not Modify
; package org.allbinary.android.input.motion.api1

class GameInputMotionEventProcessorAPI1 extends BaseGameInputMotionEventProcessor {
    f_logUtil := JNull
    f_motionRecognizer := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInputMotionEventProcessorAPI1")
            return
        GameInputMotionEventProcessorAPI1.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameInputMotionEventProcessorAPI1() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_motionRecognizer := AllMotionRecognizer().jinit_AllMotionRecognizer_0()
    }
    static getInstance_0() {
        if ((JR.eq(GameInputMotionEventProcessorAPI1.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameInputMotionEventProcessorAPI1.f_instance := GameInputMotionEventProcessorAPI1().jinit_GameInputMotionEventProcessorAPI1_0()
        }
        return GameInputMotionEventProcessorAPI1.f_instance
    }
    jinit_GameInputMotionEventProcessorAPI1_0() {
        this.jinit_BaseGameInputMotionEventProcessor_0()
        this.initFields_GameInputMotionEventProcessorAPI1()
        return this
    }
    process_1(l_motionEvent) {
        try {
            l_x := JR.d2i(l_motionEvent.getX_0())
            l_y := JR.d2i(l_motionEvent.getY_0())
            l_action := l_motionEvent.getAction_0()
            if ((JR.eq(l_action, MotionEvent.f_ACTION_DOWN))) {
                this.f_motionRecognizer.processStartMotionEvent_4(l_x, l_y, l_motionEvent.getDeviceId_0(), 0)
            } else if (((JR.eq(l_action, MotionEvent.f_ACTION_UP)) || (JR.eq(l_action, MotionEvent.f_ACTION_CANCEL)))) {
                this.f_motionRecognizer.processEndMotionEvent_4(l_x, l_y, l_motionEvent.getDeviceId_0(), 0)
            } else if ((JR.eq(l_action, MotionEvent.f_ACTION_MOVE))) {
                this.f_motionRecognizer.processDraggedMotionEvent_4(l_x, l_y, l_motionEvent.getDeviceId_0(), 0)
            }
        } catch Any as jcaughtN68508e {
            jcaughtN68508 := JR.caught(jcaughtN68508e)
            if (JR.instanceOf(jcaughtN68508, "Exception")) {
                l_e := jcaughtN68508
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN68508
            }
        }
    }
}


