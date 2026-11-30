; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonRecognizer extends JObject {
    f_logUtil := JNull
    f_rectangleCollisionUtil := JNull
    f_upGameKeyEventHandler := JNull
    f_downGameKeyEventHandler := JNull
    f_lastPressedTouchButtonInput := JNull
    f_currentlyPressedTouchButtonSingleton := JNull
    f_releaseHelper := JNull

    initFields_TouchButtonRecognizer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_rectangleCollisionUtil := RectangleCollisionUtil.getInstance_0()
        this.f_upGameKeyEventHandler := UpGameKeyEventHandler.getInstance_0()
        this.f_downGameKeyEventHandler := DownGameKeyEventHandler.getInstance_0()
        this.f_lastPressedTouchButtonInput := BasicTouchInputFactory.getInstance_0().f_NONE
        this.f_currentlyPressedTouchButtonSingleton := CurrentlyPressedTouchButtonSingleton.getInstance_0()
    }
    jinit_TouchButtonRecognizer_0() {
        this.jinit_JObject_0()
        this.initFields_TouchButtonRecognizer()
        if (TouchScreenFactory.getInstance_0().isMultiTouch_0()) {
            this.f_releaseHelper := MultitouchReleaseHelper().jinit_MultitouchReleaseHelper_1(this)
        } else {
            this.f_releaseHelper := ReleaseHelper().jinit_ReleaseHelper_1(this)
        }
        return this
    }
    processRelease_2(l_touchButtonInput, l_deviceId) {
        this.f_releaseHelper.release_2(l_touchButtonInput, l_deviceId)
        l_gameKeyEvent := l_touchButtonInput.getGameKeyEvent_0()
        this.f_upGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
        this.f_upGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
        this.f_currentlyPressedTouchButtonSingleton.remove_1(l_touchButtonInput)
    }
    releaseTouchButtonInput_3(l_x, l_y, l_deviceId) {
        l_touchButtonInput := this.f_lastPressedTouchButtonInput
        if (this.f_currentlyPressedTouchButtonSingleton.contains_1(l_touchButtonInput)) {
            this.f_lastPressedTouchButtonInput := BasicTouchInputFactory.getInstance_0().f_NONE
            this.processRelease_2(l_touchButtonInput, l_deviceId)
            return true
        } else {
            l_list := TouchButtonFactory.getInstance_0().getList_0()
            l_rectangle := JNull
            l_point := JNull
            l_touchButton := JNull
            l_index := JR.i32(l_list.size_0() - 1)
            jforN70819 := true
            while ((jforN70819 ? (jforN70819 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_touchButton := l_list.f_objectArray[l_index + 1]
                l_rectangle := l_touchButton.getRectangle_0()
                l_point := l_rectangle.getPoint_0()
                if (this.f_rectangleCollisionUtil.isInside_6(l_point.getX_0(), l_point.getY_0(), l_rectangle.getMaxX_0(), l_rectangle.getMaxY_0(), l_x, l_y)) {
                    l_touchButtonInput := l_touchButton.getTouchButtonInput_0()
                    this.processRelease_2(l_touchButtonInput, l_deviceId)
                    return true
                }
            }
        }
        return false
    }
    pressTouchButtonInput_3(l_x, l_y, l_deviceId) {
        l_list := TouchButtonFactory.getInstance_0().getList_0()
        l_rectangle := JNull
        l_point := JNull
        l_touchButton := JNull
        l_touchButtonInput := JNull
        l_gameKeyEvent := JNull
        l_index := JR.i32(l_list.size_0() - 1)
        jforN71618 := true
        while ((jforN71618 ? (jforN71618 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_touchButton := l_list.f_objectArray[l_index + 1]
            l_rectangle := l_touchButton.getRectangle_0()
            l_point := l_rectangle.getPoint_0()
            if (this.f_rectangleCollisionUtil.isInside_6(l_point.getX_0(), l_point.getY_0(), l_rectangle.getMaxX_0(), l_rectangle.getMaxY_0(), l_x, l_y)) {
                l_touchButtonInput := l_touchButton.getTouchButtonInput_0()
                if ((!this.f_currentlyPressedTouchButtonSingleton.contains_1(l_touchButtonInput))) {
                    this.f_releaseHelper.release_2(l_touchButtonInput, l_deviceId)
                    this.f_lastPressedTouchButtonInput := l_touchButtonInput
                    this.f_currentlyPressedTouchButtonSingleton.add_1(l_touchButtonInput)
                    l_gameKeyEvent := l_touchButtonInput.getGameKeyEvent_0()
                    this.f_downGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
                    this.f_downGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
                }
                return true
            }
        }
        return false
    }
}


