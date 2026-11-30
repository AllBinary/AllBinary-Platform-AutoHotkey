; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class MotionGestureEvent extends AllBinaryEventObject {
    f_motionGesture := JNull
    f_id := 0
    f_previousPoint := JNull
    f_currentPoint := JNull
    f_commonLabels := JNull
    static f_PREVIOUS := " Previous: "
    static f_HASHCODE := " hashcode: "

    initFields_MotionGestureEvent() {
        this.f_motionGesture := TouchMotionGestureFactory.getInstance_0().f_NO_MOTION
        this.f_previousPoint := PointFactory.getInstance_0().f_ZERO_ZERO
        this.f_currentPoint := PointFactory.getInstance_0().f_ZERO_ZERO
        this.f_commonLabels := CommonLabels.getInstance_0()
    }
    jinit_MotionGestureEvent_3(l_source, l_id, l_motionGesture) {
        this.jinit_AllBinaryEventObject_1(l_source)
        this.initFields_MotionGestureEvent()
        this.f_id := l_id
        this.setMotionGesture_1(l_motionGesture)
        return this
    }
    getMotionGesture_0() {
        return this.f_motionGesture
    }
    setMotionGesture_1(l_motionGesture) {
        this.f_motionGesture := l_motionGesture
    }
    getPreviousPoint_0() {
        return this.f_previousPoint
    }
    setPreviousPoint_1(l_previousPoint) {
        this.f_previousPoint := l_previousPoint
    }
    getCurrentPoint_0() {
        return this.f_currentPoint
    }
    setCurrentPoint_1(l_currentPoint) {
        this.f_currentPoint := l_currentPoint
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_motionGesture))
        l_stringBuffer.append_1(this.f_commonLabels.f_CURRENT)
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_currentPoint))
        l_stringBuffer.append_1(MotionGestureEvent.f_PREVIOUS)
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_previousPoint))
        l_stringBuffer.append_1(MotionGestureEvent.f_HASHCODE)
        l_stringBuffer.appendint_1(TsUtil.getInstance_0().hashCode_1(this))
        return l_stringBuffer.toString_0()
    }
    getId_0() {
        return this.f_id
    }
}


