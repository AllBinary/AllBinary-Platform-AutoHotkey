; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class ReleaseHelper extends JObject {
    f_touchButtonRecognizer := JNull

    initFields_ReleaseHelper() {
    }
    jinit_ReleaseHelper_1(l_touchButtonRecognizer) {
        this.jinit_JObject_0()
        this.initFields_ReleaseHelper()
        this.f_touchButtonRecognizer := l_touchButtonRecognizer
        return this
    }
    release_2(l_touchButtonInput, l_deviceId) {
        l_nextTouchButtonInput := JNull
        l_gameKeyEvent := JNull
        l_index := JR.i32(this.f_touchButtonRecognizer.f_currentlyPressedTouchButtonSingleton.size_0() - 1)
        jforN67212 := true
        while ((jforN67212 ? (jforN67212 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_nextTouchButtonInput := this.f_touchButtonRecognizer.f_currentlyPressedTouchButtonSingleton.get_1(l_index)
            l_gameKeyEvent := l_nextTouchButtonInput.getGameKeyEvent_0()
            this.f_touchButtonRecognizer.f_upGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
            this.f_touchButtonRecognizer.f_upGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
            this.f_touchButtonRecognizer.f_currentlyPressedTouchButtonSingleton.removeAt_1(l_index)
        }
    }
}


