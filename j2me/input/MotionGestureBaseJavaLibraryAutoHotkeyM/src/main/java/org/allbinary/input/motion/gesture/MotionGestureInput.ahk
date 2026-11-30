; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture

class MotionGestureInput extends Input {

    initFields_MotionGestureInput() {
    }
    jinit_MotionGestureInput_2(l_id, l_name) {
        this.jinit_Input_2(l_id, l_name)
        this.initFields_MotionGestureInput()
        l_inputFactory := InputFactory.getInstance_0()
        l_inputFactory.add_2(this.getId_0(), this)
        return this
    }
}


