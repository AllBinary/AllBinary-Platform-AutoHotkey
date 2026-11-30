; Generated Code Do Not Modify
; package org.allbinary.input

class TouchJ2ME extends JObject {
    f_logUtil := JNull
    f_DEVICE_ID := 0
    f_motionRecognizer := JNull

    initFields_TouchJ2ME() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_DEVICE_ID := 0
        this.f_motionRecognizer := AllMotionRecognizer().jinit_AllMotionRecognizer_0()
    }
    jinit_TouchJ2ME_0() {
        this.jinit_JObject_0()
        this.initFields_TouchJ2ME()
        l_motionGesturesHandler := this.f_motionRecognizer.getMotionGestureRecognizer_0().getMotionGesturesHandler_0()
        l_motionGesturesHandler.addListenerInterface_1(GameMotionGestureListener().jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory.getInstance_0()))
        return this
    }
    pointerDragged_2(l_x, l_y) {
        try {
            this.f_motionRecognizer.processDraggedMotionEvent_4(l_x, l_y, this.f_DEVICE_ID, 0)
        } catch Any as jcaughtN68611e {
            jcaughtN68611 := JR.caught(jcaughtN68611e)
            if (JR.instanceOf(jcaughtN68611, "Exception")) {
                l_e := jcaughtN68611
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "pointerDragged", l_e)
            } else {
                throw jcaughtN68611
            }
        }
    }
    pointerPressed_2(l_x, l_y) {
        try {
            this.f_motionRecognizer.processStartMotionEvent_4(l_x, l_y, this.f_DEVICE_ID, 0)
        } catch Any as jcaughtN68869e {
            jcaughtN68869 := JR.caught(jcaughtN68869e)
            if (JR.instanceOf(jcaughtN68869, "Exception")) {
                l_e := jcaughtN68869
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "pointerPressed", l_e)
            } else {
                throw jcaughtN68869
            }
        }
    }
    pointerReleased_2(l_x, l_y) {
        try {
            this.f_motionRecognizer.processEndMotionEvent_4(l_x, l_y, this.f_DEVICE_ID, 0)
        } catch Any as jcaughtN69127e {
            jcaughtN69127 := JR.caught(jcaughtN69127e)
            if (JR.instanceOf(jcaughtN69127, "Exception")) {
                l_e := jcaughtN69127
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "pointerReleased", l_e)
            } else {
                throw jcaughtN69127
            }
        }
    }
}


