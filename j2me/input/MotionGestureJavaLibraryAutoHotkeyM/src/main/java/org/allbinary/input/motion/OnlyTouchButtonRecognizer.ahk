; Generated Code Do Not Modify
; package org.allbinary.input.motion

class OnlyTouchButtonRecognizer extends MotionRecognizer {
    f_touchButtonRecognizer := JNull
    f_touchButtonProcessing := false

    initFields_OnlyTouchButtonRecognizer() {
        this.f_touchButtonProcessing := false
    }
    jinit_OnlyTouchButtonRecognizer_0() {
        this.jinit_MotionRecognizer_0()
        this.initFields_OnlyTouchButtonRecognizer()
        this.f_touchButtonRecognizer := TouchButtonRecognizer().jinit_TouchButtonRecognizer_0()
        return this
    }
    processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        if (this.f_touchButtonRecognizer.pressTouchButtonInput_3(l_x, l_y, l_deviceId)) {
            this.f_touchButtonProcessing := true
        }
    }
    processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        if (this.f_touchButtonProcessing) {
            this.f_touchButtonProcessing := false
        }
        if (this.f_touchButtonRecognizer.releaseTouchButtonInput_3(l_x, l_y, l_deviceId)) {
            return
        }
    }
    processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        if (this.f_touchButtonProcessing) {
            this.f_touchButtonRecognizer.pressTouchButtonInput_3(l_x, l_y, l_deviceId)
        }
    }
}


