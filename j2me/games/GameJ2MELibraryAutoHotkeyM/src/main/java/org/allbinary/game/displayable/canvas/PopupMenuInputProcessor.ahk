; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class PopupMenuInputProcessor extends BasicMenuInputProcessor {
    f_rectangleCollisionUtil := JNull
    f_CLICK_DELAY := 0
    f_clickTimeHelper := JNull
    f_rectangle := JNull

    initFields_PopupMenuInputProcessor() {
        this.f_rectangleCollisionUtil := RectangleCollisionUtil.getInstance_0()
        this.f_CLICK_DELAY := 120
        this.f_clickTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(this.f_CLICK_DELAY)
    }
    jinit_PopupMenuInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_rectangle) {
        this.jinit_BasicMenuInputProcessor_3(l_gameKeyEventList, l_playerInputId, l_gameCanvas)
        this.initFields_PopupMenuInputProcessor()
        this.f_rectangle := l_rectangle
        return this
    }
    init_1(l_rectangle) {
        this.f_rectangle := l_rectangle
    }
    processInput_1(l_key) {
        if ((l_key == Canvas.f_KEY_STAR)) {
            l_gameCanvas := this.getCanvas_0()
            l_gameCanvas.toggleMenu_0()
            return 1
        }
        return 0
    }
    processInputList_0() {
        try {
            l_motionInputsIndex := this.processMotionInputs_0()
            l_list := this.getGameKeyEventList_0()
            l_size := l_list.size_0()
            l_key := 0
            l_gameKeyEvent := JNull
            l_index := 0
            jforN82826 := true
            while ((jforN82826 ? (jforN82826 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_gameKeyEvent := l_list.f_objectArray[l_index + 1]
                if ((l_gameKeyEvent != JNull)) {
                    l_key := l_gameKeyEvent.getKey_0()
                    if ((this.processInput_1(l_key) == 1)) {
                        break
                    }
                }
            }
            this.clear_0()
            if (((l_size > 0) || (l_motionInputsIndex >= 0))) {
                return 1
            } else {
                return JR.i32(-(1))
            }
        } catch Any as jcaughtN82632e {
            jcaughtN82632 := JR.caught(jcaughtN82632e)
            if (JR.instanceOf(jcaughtN82632, "Exception")) {
                l_e := jcaughtN82632
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, GameInputStrings.getInstance_0().f_PROCESS_INPUT, l_e)
            return JR.i32(-(1))
            } else {
                throw jcaughtN82632
            }
        }
    }
    processMotionInputs_0() {
        l_lastIndex := JR.i32(this.f_motionGestureEventList.size_0() - 1)
        if ((l_lastIndex >= 0)) {
            l_motionGestureEvent := this.f_motionGestureEventList.f_objectArray[l_lastIndex + 1]
            this.processMotionInput_1(l_motionGestureEvent)
        }
        this.f_motionGestureEventList.clear_0()
        return l_lastIndex
    }
    processMotionInput_1(l_motionGestureEvent) {
        if ((l_motionGestureEvent == JNull)) {
            this.f_logUtil.putF_3("Exception: Bug", this, this.f_gameInputStrings.f_PROCESS_MOTION_INPUT)
            return
        }
        l_touchMotionGestureFactory := TouchMotionGestureFactory.getInstance_0()
        l_motionGestureInput := l_motionGestureEvent.getMotionGesture_0()
        if ((JR.eq(l_motionGestureInput, l_touchMotionGestureFactory.f_RELEASED))) {
            l_point := l_motionGestureEvent.getCurrentPoint_0()
            l_rectPoint := this.f_rectangle.getPoint_0()
            if (this.f_rectangleCollisionUtil.isInside_6(l_rectPoint.getX_0(), l_rectPoint.getY_0(), JR.i32(this.f_rectangle.getMaxX_0() + 20), this.f_rectangle.getMaxY_0(), l_point.getX_0(), l_point.getY_0())) {
                if (this.f_clickTimeHelper.isTimeTNT_0()) {
                    l_gameCanvas := this.getCanvas_0()
                    l_gameCanvas.toggleMenu_0()
                }
            }
        }
    }
}


