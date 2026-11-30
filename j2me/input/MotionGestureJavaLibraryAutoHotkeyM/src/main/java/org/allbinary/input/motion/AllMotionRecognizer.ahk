; Generated Code Do Not Modify
; package org.allbinary.input.motion

class AllMotionRecognizer extends MotionRecognizer {
    f_logUtil := JNull
    f_motionGestureRecognizer := JNull
    f_touchButtonProcessing := false
    f_touchButtonRecognizer := JNull
    f_id := 0
    f_lastX := 0
    f_lastY := 0
    static f_index := 0
    static f_pointCircularPool := JNull

    static __New() {
        if (this.Prototype.__Class != "AllMotionRecognizer")
            return
        AllMotionRecognizer.f_pointCircularPool := GPointCircularPool().jinit_GPointCircularPool_1(40)
    }

    initFields_AllMotionRecognizer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_touchButtonProcessing := false
    }
    jinit_AllMotionRecognizer_0() {
        this.jinit_MotionRecognizer_0()
        this.initFields_AllMotionRecognizer()
        this.f_id := (AllMotionRecognizer.f_index++)
        this.f_motionGestureRecognizer := MotionGestureRecognizer().jinit_MotionGestureRecognizer_1(this.f_id)
        this.f_touchButtonRecognizer := TouchButtonRecognizer().jinit_TouchButtonRecognizer_0()
        return this
    }
    processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        if (this.f_touchButtonRecognizer.pressTouchButtonInput_3(l_x, l_y, l_deviceId)) {
            this.f_touchButtonProcessing := true
        }
        if ((!this.f_touchButtonProcessing)) {
            l_point := AllMotionRecognizer.f_pointCircularPool.getNextInstance_0()
            l_point.setX_1(l_x)
            l_point.setY_1(l_y)
            this.f_motionGestureRecognizer.processPressedMotionEvent_3(l_point, l_deviceId, l_modifiers)
        }
    }
    processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        if (this.f_touchButtonRecognizer.releaseTouchButtonInput_3(l_x, l_y, l_deviceId)) {
        }
        if ((!this.f_touchButtonProcessing)) {
            l_point := AllMotionRecognizer.f_pointCircularPool.getNextInstance_0()
            l_point.setX_1(l_x)
            l_point.setY_1(l_y)
            this.f_motionGestureRecognizer.processReleasedMotionEvent_3(l_point, l_deviceId, l_modifiers)
        }
        if (this.f_touchButtonProcessing) {
            this.f_touchButtonProcessing := false
        }
    }
    processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        if (this.f_touchButtonProcessing) {
            this.f_touchButtonRecognizer.pressTouchButtonInput_3(l_x, l_y, l_deviceId)
        }
        if ((!this.f_touchButtonProcessing)) {
            l_point := AllMotionRecognizer.f_pointCircularPool.getNextInstance_0()
            l_point.setX_1(l_x)
            l_point.setY_1(l_y)
            this.f_motionGestureRecognizer.processDraggedMotionEvent_3(l_point, l_deviceId, l_modifiers)
        }
    }
    processMovedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        if (((l_x != this.f_lastX) || (l_y != this.f_lastY))) {
            this.f_lastX := l_x
            this.f_lastY := l_y
            l_point := AllMotionRecognizer.f_pointCircularPool.getNextInstance_0()
            l_point.setX_1(l_x)
            l_point.setY_1(l_y)
            this.f_motionGestureRecognizer.processMovedMotionEvent_3(l_point, l_deviceId, l_modifiers)
        }
    }
    processScrolledMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) {
        l_point := AllMotionRecognizer.f_pointCircularPool.getNextInstance_0()
        l_point.setX_1(l_x)
        l_point.setY_1(l_y)
        this.f_motionGestureRecognizer.processScrolledMotionEvent_3(l_point, l_deviceId, l_modifiers)
    }
    getMotionGestureRecognizer_0() {
        return this.f_motionGestureRecognizer
    }
}


