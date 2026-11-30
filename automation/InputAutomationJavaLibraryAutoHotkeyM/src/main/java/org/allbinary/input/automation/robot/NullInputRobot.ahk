; Generated Code Do Not Modify
; package org.allbinary.input.automation.robot

class NullInputRobot extends AbstractInputRobot {
    static jinterfaces := " InputRobotInterface "
    f_logUtil := JNull
    static f_LIBRARY_NAME := "null"
    static f_NAME := "NULL"

    initFields_NullInputRobot() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NullInputRobot_0() {
        this.jinit_AbstractInputRobot_1(JNull)
        this.initFields_NullInputRobot()
        return this
    }
    getName_0() {
        return NullInputRobot.f_NAME
    }
    getHelpSet_0() {
        return JNull
    }
    getMousePoint_0() {
        return PointFactory.getInstance_2(0, 0)
    }
    keyPress_1(l_keycode) {
        this.f_logUtil.putF_3(("KeyCode: " . JR.str(l_keycode)), this, "keyPress")
    }
    keyRelease_1(l_keycode) {
        this.f_logUtil.putF_3(("KeyCode: " . JR.str(l_keycode)), this, "keyRelease")
    }
    mouseMove_2(l_x, l_y) {
        this.f_logUtil.putF_3(((("X: " . JR.str(l_x)) . " Y: ") . JR.str(l_y)), this, "mouseMove")
    }
    mousePress_1(l_buttons) {
        this.f_logUtil.putF_3(("Buttons: " . JR.str(l_buttons)), this, "mousePress")
    }
    mouseRelease_1(l_buttons) {
        this.f_logUtil.putF_3(("Buttons: " . JR.str(l_buttons)), this, "mouseRelease")
    }
    createScreenCapture_1(l_screenRect) {
        return JNull
    }
    delay_1(l_ms) {
    }
    getAutoDelay_0() {
        return JR.i32(-(1))
    }
    getPixelColor_2(l_x, l_y) {
        return JNull
    }
    isAutoWaitForIdle_0() {
        return false
    }
    mouseWheel_1(l_wheelAmt) {
    }
    setAutoDelay_1(l_ms) {
    }
    setAutoWaitForIdle_1(l_isOn) {
    }
    toString_0() {
        return "DirectXWindowsInputRobot"
    }
    waitForIdle_0() {
    }
    mouseMove_1(l_point) {
        super.mouseMove_1(l_point)
    }
    mouseMoveToTarget_1(l_rectangle) {
        super.mouseMoveToTarget_1(l_rectangle)
    }
    mouseMoveToTarget_3(l_rectangle, l_x, l_y) {
        super.mouseMoveToTarget_3(l_rectangle, l_x, l_y)
    }
}


