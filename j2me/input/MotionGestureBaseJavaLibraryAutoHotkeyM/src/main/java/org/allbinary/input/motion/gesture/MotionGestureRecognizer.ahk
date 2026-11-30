; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture

class MotionGestureRecognizer extends JObject {
    f_logUtil := JNull
    f_j2seMath := JNull
    f_origin := JNull
    f_previous := JNull
    f_intermediate := JNull
    f_line := JNull
    f_motionGesturesHandler := JNull
    f_movedMotionGesturesHandler := JNull
    f_scrolledMotionGesturesHandler := JNull
    f_motionEventCircularPool := JNull

    initFields_MotionGestureRecognizer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_j2seMath := J2SEMath.getInstance_0()
        this.f_origin := PointFactory.getInstance_0().f_ZERO_ZERO
        this.f_previous := this.f_origin
        this.f_intermediate := this.f_origin
        this.f_line := Line().jinit_Line_2(this.f_origin, this.f_origin)
    }
    jinit_MotionGestureRecognizer_1(l_id) {
        this.jinit_JObject_0()
        this.initFields_MotionGestureRecognizer()
        this.f_motionEventCircularPool := MotionEventCircularPool.createPool_1(l_id)
        l_motionGesturesHandler := BasicEventHandler().jinit_BasicEventHandler_0()
        l_movedMotionGesturesHandler := l_motionGesturesHandler
        l_scrolledMotionGesturesHandler := l_motionGesturesHandler
        try {
            l_motionGesturesHandler := BasicMotionGesturesHandler.getInstance_0()
            l_movedMotionGesturesHandler := MovedMotionGesturesHandler.getInstance_0()
            l_scrolledMotionGesturesHandler := ScrolledMotionGesturesHandler.getInstance_0()
        } catch Any as jcaughtN70085e {
            jcaughtN70085 := JR.caught(jcaughtN70085e)
            if (JR.instanceOf(jcaughtN70085, "Exception")) {
                l_e := jcaughtN70085
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN70085
            }
        }
        this.f_motionGesturesHandler := l_motionGesturesHandler
        this.f_movedMotionGesturesHandler := l_movedMotionGesturesHandler
        this.f_scrolledMotionGesturesHandler := l_scrolledMotionGesturesHandler
        return this
    }
    processPressedMotionEvent_3(l_current, l_deviceId, l_button) {
        this.f_intermediate := this.f_origin
        this.f_previous := this.f_origin
        l_event := this.f_motionEventCircularPool.getInstance_1(TouchMotionGestureFactory.getInstance_0().f_PRESSED)
        l_event.setPreviousPoint_1(this.f_previous)
        l_event.setCurrentPoint_1(l_current)
        this.f_motionGesturesHandler.fireEvent_1(l_event)
        return true
    }
    processReleasedMotionEvent_3(l_current, l_deviceId, l_button) {
        l_event := this.f_motionEventCircularPool.getInstance_1(TouchMotionGestureFactory.getInstance_0().f_RELEASED)
        l_event.setPreviousPoint_1(this.f_previous)
        l_event.setCurrentPoint_1(l_current)
        this.f_motionGesturesHandler.fireEvent_1(l_event)
        return true
    }
    processDraggedMotionEvent_3(l_current, l_deviceId, l_buttonMask) {
        if (((JR.eq(this.f_previous, this.f_origin)) || (JR.eq(this.f_intermediate, this.f_origin)))) {
            this.f_previous := l_current
            this.f_intermediate := l_current
            return
        }
        this.f_line.setP1_1(this.f_previous)
        this.f_line.setP2_1(l_current)
        l_minimumMotionGesture := MotionGestureConfigurationFactory.getInstance_0().getMinimumMotionGesture_0()
        if (((this.f_j2seMath.abs_1(JR.f32(this.f_line.getDeltaX_0())) < l_minimumMotionGesture) && (this.f_j2seMath.abs_1(JR.f32(this.f_line.getDeltaY_0())) < l_minimumMotionGesture))) {
            this.f_intermediate := l_current
            return
        }
        l_gradient := this.f_line.getGradient_0()
        l_absGradient := Float(this.f_j2seMath.abs_1(JR.f32(l_gradient)))
        l_conf := MotionGestureConfigurationFactory.getInstance_0()
        l_touchMotionGestureFactory := TouchMotionGestureFactory.getInstance_0()
        l_newMotionGesture := l_touchMotionGestureFactory.f_NO_MOTION
        l_diagonalToleranceHigher := 12.0
        l_diagonalToleranceLower := 12.0
        if (l_conf.isDiagonalMotionGestureAllowed_0()) {
            l_diagonalToleranceHigher := Float((JR.i32(90 - l_conf.getDiagonalTolerance_0())))
            l_diagonalToleranceLower := Float(l_conf.getDiagonalTolerance_0())
        }
        if ((l_absGradient > Math.tan_1(Math.toRadians_1(l_diagonalToleranceHigher)))) {
            if ((this.f_line.getDeltaY_0() > 0.0)) {
                l_newMotionGesture := l_touchMotionGestureFactory.f_UP
            } else {
                l_newMotionGesture := l_touchMotionGestureFactory.f_DOWN
            }
        } else {
            if ((l_absGradient < Math.tan_1(Math.toRadians_1(l_diagonalToleranceLower)))) {
                if ((this.f_line.getDeltaX_0() > 0.0)) {
                    l_newMotionGesture := l_touchMotionGestureFactory.f_LEFT
                } else {
                    l_newMotionGesture := l_touchMotionGestureFactory.f_RIGHT
                }
            } else {
                if ((l_gradient > 0.0)) {
                    if ((this.f_line.getDeltaX_0() > 0.0)) {
                        l_newMotionGesture := l_touchMotionGestureFactory.f_DIAGONAL_UP_LEFT
                    } else {
                        l_newMotionGesture := l_touchMotionGestureFactory.f_DIAGONAL_DOWN_RIGHT
                    }
                } else {
                    if ((this.f_line.getDeltaX_0() > 0.0)) {
                        l_newMotionGesture := l_touchMotionGestureFactory.f_DIAGONAL_DOWN_LEFT
                    } else {
                        l_newMotionGesture := l_touchMotionGestureFactory.f_DIAGONAL_UP_RIGHT
                    }
                }
            }
        }
        this.f_previous := l_current
        this.f_intermediate := l_current
        l_event := this.f_motionEventCircularPool.getInstance_1(l_newMotionGesture)
        l_event.setPreviousPoint_1(this.f_previous)
        l_event.setCurrentPoint_1(l_current)
        this.f_motionGesturesHandler.fireEvent_1(l_event)
        return
    }
    processMovedMotionEvent_3(l_current, l_deviceId, l_button) {
        l_event := this.f_motionEventCircularPool.getInstance_1(TouchMotionGestureFactory.getInstance_0().f_NO_MOTION)
        l_event.setPreviousPoint_1(this.f_previous)
        l_event.setCurrentPoint_1(l_current)
        this.f_movedMotionGesturesHandler.fireEvent_1(l_event)
        return true
    }
    processScrolledMotionEvent_3(l_current, l_deviceId, l_button) {
        l_touchMotionGestureFactory := TouchMotionGestureFactory.getInstance_0()
        l_newMotionGesture := l_touchMotionGestureFactory.f_NO_MOTION
        if ((l_button > 0)) {
            l_newMotionGesture := l_touchMotionGestureFactory.f_SCROLL_UP
        } else if ((l_button < 0)) {
            l_newMotionGesture := l_touchMotionGestureFactory.f_SCROLL_DOWN
        }
        l_event := this.f_motionEventCircularPool.getInstance_1(l_newMotionGesture)
        l_event.setPreviousPoint_1(this.f_previous)
        l_event.setCurrentPoint_1(l_current)
        this.f_scrolledMotionGesturesHandler.fireEvent_1(l_event)
        return true
    }
    getMotionGesturesHandler_0() {
        return this.f_motionGesturesHandler
    }
}


