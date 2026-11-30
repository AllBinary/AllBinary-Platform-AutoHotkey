; Generated Code Do Not Modify
; package org.allbinary.input.automation.robot

class InputRobot extends JObject {
    static jinterfaces := " InputRobotInterface "
    f_logUtil := JNull
    f_robot := JNull
    static f_NAME := "Java Robot"

    initFields_InputRobot() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InputRobot_1(l_graphicsDevice) {
        this.jinit_JObject_0()
        this.initFields_InputRobot()
        this.f_robot := Robot().jinit_Robot_1(l_graphicsDevice)
        return this
    }
    getName_0() {
        return InputRobot.f_NAME
    }
    getHelpSet_0() {
        return JNull
    }
    getMousePoint_0() {
        l_point := MouseInfo.getPointerInfo_0().getLocation_0()
        return l_point
    }
    mouseMoveToTarget_3(l_rectangle, l_x, l_y) {
        l_point := PointHelper.getCenterPoint_1(l_rectangle)
        this.f_robot.mouseMove_2((l_point.f_x + l_x), (l_point.f_y + l_y))
        l_message := StringMaker().jinit_StringMaker_0().append_1("Moved Mouse To: x: ").appendint_1(l_point.f_x).append_1(" y: ").appendint_1(l_point.f_y).append_1(" in the middle of: ").append_1(StringUtil.getInstance_0().toString_1(l_rectangle)).toString_0()
        this.f_logUtil.putF_3(l_message, this, "moveMouseToTarget")
    }
    mouseMove_1(l_point) {
        this.mouseMove_2(l_point.f_x, l_point.f_y)
    }
    mouseMove_2_int_int(l_x, l_y) {
        this.f_robot.mouseMove_2(l_x, l_y)
        l_message := StringMaker().jinit_StringMaker_0().append_1("Moved Mouse To: x: ").appendint_1(l_x).append_1(" y: ").appendint_1(l_y).toString_0()
        this.f_logUtil.putF_3(l_message, this, "moveMouse")
    }
    mouseMoveToTarget_1(l_rectangle) {
        this.mouseMoveToTarget_3(l_rectangle, 0, 0)
    }
    createScreenCapture_1(l_screenRect) {
        return this.f_robot.createScreenCapture_1(l_screenRect)
    }
    delay_1(l_ms) {
        this.f_robot.delay_1(l_ms)
    }
    getAutoDelay_0() {
        return this.f_robot.getAutoDelay_0()
    }
    getPixelColor_2(l_x, l_y) {
        return this.f_robot.getPixelColor_2(l_x, l_y)
    }
    isAutoWaitForIdle_0() {
        return this.f_robot.isAutoWaitForIdle_0()
    }
    keyPress_1(l_keycode) {
        this.f_robot.keyPress_1(l_keycode)
    }
    keyRelease_1(l_keycode) {
        this.f_robot.keyRelease_1(l_keycode)
    }
    mouseMove_2_Integer_Integer(l_x, l_y) {
        this.f_robot.mouseMove_2(l_x, l_y)
    }
    mousePress_1(l_buttons) {
        this.f_robot.mousePress_1(l_buttons)
    }
    mouseRelease_1(l_buttons) {
        this.f_robot.mouseRelease_1(l_buttons)
    }
    mouseWheel_1(l_wheelAmt) {
        this.f_robot.mouseWheel_1(l_wheelAmt)
    }
    setAutoDelay_1(l_ms) {
        this.f_robot.setAutoDelay_1(l_ms)
    }
    setAutoWaitForIdle_1(l_isOn) {
        this.f_robot.setAutoWaitForIdle_1(l_isOn)
    }
    toString_0() {
        return this.f_robot.toString_0()
    }
    waitForIdle_0() {
        this.f_robot.waitForIdle_0()
    }
    on_0() {
    }
    off_0() {
    }
    mouseMove_2(a1, a2) {
        if (JR.isInt(a1) && JR.isInt(a2))
            return this.mouseMove_2_int_int(a1, a2)
        if (JR.isInt(a1) && JR.isInt(a2))
            return this.mouseMove_2_Integer_Integer(a1, a2)
        return this.mouseMove_2_int_int(a1, a2)
    }
}


