; Generated Code Do Not Modify
; package org.allbinary.input.motion

class GestureOnlyMotionRecognizer extends MotionRecognizer {
    f_motionGestureRecognizer := JNull
    f_id := 0
    static f_index := 0
    static f_pointCircularPool := JNull

    static __New() {
        if (this.Prototype.__Class != "GestureOnlyMotionRecognizer")
            return
        GestureOnlyMotionRecognizer.f_pointCircularPool := GPointCircularPool().jinit_GPointCircularPool_1(40)
    }

    initFields_GestureOnlyMotionRecognizer() {
    }
    jinit_GestureOnlyMotionRecognizer_0() {
        this.jinit_MotionRecognizer_0()
        this.initFields_GestureOnlyMotionRecognizer()
        this.f_id := (GestureOnlyMotionRecognizer.f_index++)
        this.f_motionGestureRecognizer := MotionGestureRecognizer().jinit_MotionGestureRecognizer_1(this.f_id)
        return this
    }
    processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        l_point := GestureOnlyMotionRecognizer.f_pointCircularPool.getNextInstance_0()
        l_point.setX_1(l_x)
        l_point.setY_1(l_y)
        this.f_motionGestureRecognizer.processPressedMotionEvent_3(l_point, l_deviceId, l_modifiers)
    }
    processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        l_point := GestureOnlyMotionRecognizer.f_pointCircularPool.getNextInstance_0()
        l_point.setX_1(l_x)
        l_point.setY_1(l_y)
        this.f_motionGestureRecognizer.processReleasedMotionEvent_3(l_point, l_deviceId, l_modifiers)
    }
    processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        l_point := GestureOnlyMotionRecognizer.f_pointCircularPool.getNextInstance_0()
        l_point.setX_1(l_x)
        l_point.setY_1(l_y)
        this.f_motionGestureRecognizer.processDraggedMotionEvent_3(l_point, l_deviceId, l_modifiers)
    }
}


