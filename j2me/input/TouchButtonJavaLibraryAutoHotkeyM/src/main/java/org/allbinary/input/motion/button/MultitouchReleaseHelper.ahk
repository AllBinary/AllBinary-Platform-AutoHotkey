; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class MultitouchReleaseHelper extends ReleaseHelper {

    initFields_MultitouchReleaseHelper() {
    }
    jinit_MultitouchReleaseHelper_1(l_touchButtonRecognizer) {
        this.jinit_ReleaseHelper_1(l_touchButtonRecognizer)
        this.initFields_MultitouchReleaseHelper()
        return this
    }
    release_2(l_touchButtonInput, l_deviceId) {
        l_cancelTouchButtonInput := CancelTouchButtonInputFactory.getInstance_0().getCancel_1(l_touchButtonInput)
        l_nextTouchButtonInput := JNull
        l_gameKeyEvent := JNull
        l_index := JR.i32(this.f_touchButtonRecognizer.f_currentlyPressedTouchButtonSingleton.size_0() - 1)
        jforN67296 := true
        while ((jforN67296 ? (jforN67296 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_nextTouchButtonInput := this.f_touchButtonRecognizer.f_currentlyPressedTouchButtonSingleton.get_1(l_index)
            if ((JR.eq(l_cancelTouchButtonInput, l_nextTouchButtonInput))) {
                l_gameKeyEvent := l_nextTouchButtonInput.getGameKeyEvent_0()
                this.f_touchButtonRecognizer.f_upGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
                this.f_touchButtonRecognizer.f_upGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
                this.f_touchButtonRecognizer.f_currentlyPressedTouchButtonSingleton.removeAt_1(l_index)
            }
        }
    }
}


