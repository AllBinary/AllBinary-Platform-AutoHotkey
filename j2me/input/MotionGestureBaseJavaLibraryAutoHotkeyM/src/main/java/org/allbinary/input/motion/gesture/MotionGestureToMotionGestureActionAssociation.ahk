; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture

class MotionGestureToMotionGestureActionAssociation extends JObject {
    f_list := JNull
    f_motionGestureAction := JNull

    initFields_MotionGestureToMotionGestureActionAssociation() {
    }
    jinit_MotionGestureToMotionGestureActionAssociation_2(l_list, l_commandAction) {
        this.jinit_JObject_0()
        this.initFields_MotionGestureToMotionGestureActionAssociation()
        this.f_list := l_list
        this.f_motionGestureAction := l_commandAction
        return this
    }
    getMotionGesture_0() {
        return this.f_list
    }
    setMotionGestures_1(l_list) {
        this.f_list := l_list
    }
    getCommandAction_0() {
        return this.f_motionGestureAction
    }
    setMotionGestureAction_1(l_commandAction) {
        this.f_motionGestureAction := l_commandAction
    }
    isMotionGestureArrayEquals_1(l_aList) {
        l_size := l_aList.size_0()
        if ((this.f_list.size_0() != l_size)) {
            return false
        }
        l_i := JR.i32(l_size - 1)
        jforN67109 := true
        while ((jforN67109 ? (jforN67109 := false, true) : (l_i--, true)) && ((l_i >= 0))) {
            if ((!JR.eq(l_aList.f_objectArray[l_i + 1], this.f_list.f_objectArray[l_i + 1]))) {
                return false
            }
        }
        return true
    }
}


