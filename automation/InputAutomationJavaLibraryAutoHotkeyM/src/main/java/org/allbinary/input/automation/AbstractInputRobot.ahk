; Generated Code Do Not Modify
; package org.allbinary.input.automation

class AbstractInputRobot extends JObject {
    f_logUtil := JNull
    f_helpSet := JNull

    initFields_AbstractInputRobot() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AbstractInputRobot_1(l_helpSet) {
        this.jinit_JObject_0()
        this.initFields_AbstractInputRobot()
        this.setHelpSet_1(l_helpSet)
        return this
    }
    getHelpSet_0() {
        return this.f_helpSet
    }
    mouseMove_1(l_point) {
        this.mouseMove_2(l_point.f_x, l_point.f_y)
        this.f_logUtil.putF_3(((("Moved Mouse To: x: " . JR.str(l_point.f_x)) . " y: ") . JR.str(l_point.f_y)), this, "moveMouse")
    }
    mouseMoveToTarget_3(l_rectangle, l_x, l_y) {
        l_point := PointHelper.getCenterPoint_1(l_rectangle)
        this.mouseMove_2((l_point.f_x + l_x), (l_point.f_y + l_y))
        this.f_logUtil.putF_3(((((("Moved Mouse To: x: " . JR.str(l_point.f_x)) . " y: ") . JR.str(l_point.f_y)) . " in the middle of: ") . JR.str(l_rectangle)), this, "moveMouseToTarget")
    }
    mouseMoveToTarget_1(l_rectangle) {
        this.mouseMoveToTarget_3(l_rectangle, 0, 0)
    }
    mouseMove_2(l_x, l_y) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setHelpSet_1(l_helpSet) {
        this.f_helpSet := l_helpSet
    }
}


