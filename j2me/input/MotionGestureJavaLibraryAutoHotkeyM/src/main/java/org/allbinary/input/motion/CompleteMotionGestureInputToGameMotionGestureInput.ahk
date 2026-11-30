; Generated Code Do Not Modify
; package org.allbinary.input.motion

class CompleteMotionGestureInputToGameMotionGestureInput extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CompleteMotionGestureInputToGameMotionGestureInput")
            return
        CompleteMotionGestureInputToGameMotionGestureInput.f_instance := CompleteMotionGestureInputToGameMotionGestureInput().jinit_CompleteMotionGestureInputToGameMotionGestureInput_0()
    }

    initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        this.f_logUtil := LogUtil.getInstance_0()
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
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            PreLogUtil.put_3("Compound Motion Gestures", this, l_commonStrings.f_INIT)
            l_motionGestureConfiguration := MotionGestureConfigurationFactory.getInstance_0()
            l_touchMotionGestureFactory := TouchMotionGestureFactory.getInstance_0()
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_DIAGONAL_DOWN_LEFT)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, DiagonalDownLeftTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_DIAGONAL_DOWN_RIGHT)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, DiagonalDownRightTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_DIAGONAL_UP_LEFT)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, DiagonalUpLeftTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_DIAGONAL_UP_RIGHT)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, DiagonalUpRightTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_LEFT)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, LeftTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_RIGHT)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, RightTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_DOWN)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, DownTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_UP)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, UpTouchInputToGameKeyEventAction.getInstance_0())
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.add_1(l_touchMotionGestureFactory.f_RELEASED)
            l_motionGestureConfiguration.addMotionGestureAction_2(l_list, ReleaseTouchInputToGameKeyEventAction.getInstance_0())
        } catch Any as jcaughtN69681e {
            jcaughtN69681 := JR.caught(jcaughtN69681e)
            if (JR.instanceOf(jcaughtN69681, "Exception")) {
                l_e := jcaughtN69681
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN69681
            }
        }
    }
}


