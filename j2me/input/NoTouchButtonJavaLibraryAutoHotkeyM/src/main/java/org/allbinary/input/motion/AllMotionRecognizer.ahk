; Generated Code Do Not Modify
; package org.allbinary.input.motion

class AllMotionRecognizer extends JObject {
    f_id := 0
    static f_index := 0

    initFields_AllMotionRecognizer() {
    }
    jinit_AllMotionRecognizer_0() {
        this.jinit_JObject_0()
        this.initFields_AllMotionRecognizer()
        this.f_id := (AllMotionRecognizer.f_index++)
        return this
    }
    processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
    }
    processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
    }
    processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
    }
    processMovedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
    }
    processScrolledMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
    }
    getId_0() {
        return this.f_id
    }
}


