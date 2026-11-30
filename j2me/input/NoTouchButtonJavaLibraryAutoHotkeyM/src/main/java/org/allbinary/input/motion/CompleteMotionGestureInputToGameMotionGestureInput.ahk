; Generated Code Do Not Modify
; package org.allbinary.input.motion

class CompleteMotionGestureInputToGameMotionGestureInput extends JObject {
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CompleteMotionGestureInputToGameMotionGestureInput")
            return
        CompleteMotionGestureInputToGameMotionGestureInput.f_instance := CompleteMotionGestureInputToGameMotionGestureInput().jinit_CompleteMotionGestureInputToGameMotionGestureInput_0()
    }

    initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_CompleteMotionGestureInputToGameMotionGestureInput_0() {
        this.jinit_JObject_0()
        this.initFields_CompleteMotionGestureInputToGameMotionGestureInput()
        return this
    }
    static getInstance_0() {
        return CompleteMotionGestureInputToGameMotionGestureInput.f_instance
    }
    init_0() {
        PreLogUtil.put_3("No Touch Button = No Compound Motion Gestures", this, this.f_commonStrings.f_INIT)
    }
}


