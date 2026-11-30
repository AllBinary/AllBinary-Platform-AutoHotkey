; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture

class MirrorMotionGestureEventUtil extends JObject {
    f_motionEventCircularPool := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MirrorMotionGestureEventUtil")
            return
        MirrorMotionGestureEventUtil.f_instance := MirrorMotionGestureEventUtil().jinit_MirrorMotionGestureEventUtil_0()
    }

    initFields_MirrorMotionGestureEventUtil() {
    }
    jinit_MirrorMotionGestureEventUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MirrorMotionGestureEventUtil()
        this.f_motionEventCircularPool := MotionEventCircularPool.createPool_1(JInteger.f_MAX_VALUE)
        return this
    }
    mirrorVerticle_2(l_motionGestureEvent, l_halfWidth) {
        l_event := this.f_motionEventCircularPool.getInstance_1(l_motionGestureEvent.getMotionGesture_0())
        l_previousNewX := this.getNewX_2(l_motionGestureEvent.getPreviousPoint_0().getX_0(), l_halfWidth)
        l_currentNewX := this.getNewX_2(l_motionGestureEvent.getCurrentPoint_0().getX_0(), l_halfWidth)
        l_pointFactory := PointFactory.getInstance_0()
        l_mirroredPreviousPoint := l_pointFactory.createXY_2(l_previousNewX, l_motionGestureEvent.getPreviousPoint_0().getY_0())
        l_mirroredCurrentPoint := l_pointFactory.createXY_2(l_currentNewX, l_motionGestureEvent.getCurrentPoint_0().getY_0())
        l_event.setPreviousPoint_1(l_mirroredPreviousPoint)
        l_event.setCurrentPoint_1(l_mirroredCurrentPoint)
        return l_event
    }
    getNewX_2(l_x, l_halfWidth) {
        l_newX := 0
        if ((l_x > l_halfWidth)) {
            l_newX := JR.i32(l_halfWidth - (JR.i32(l_x - l_halfWidth)))
        } else {
            l_newX := JR.i32(l_halfWidth + (JR.i32(l_halfWidth - l_x)))
        }
        return l_newX
    }
    static getInstance_0() {
        return MirrorMotionGestureEventUtil.f_instance
    }
}


