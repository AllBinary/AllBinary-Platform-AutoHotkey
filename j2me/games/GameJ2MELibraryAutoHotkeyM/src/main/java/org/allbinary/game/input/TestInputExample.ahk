; Generated Code Do Not Modify
; package org.allbinary.game.input

class TestInputExample extends JObject {
    static jinterfaces := " TestInputInterface "
    f_testValue := 0

    initFields_TestInputExample() {
    }

    jinit_TestInputExample_0() {
        this.jinit_JObject_0()
        this.initFields_TestInputExample()
        return this
    }
    up_0() {
    }
    down_0() {
    }
    left_0() {
        this.f_testValue++
    }
    right_0() {
        this.f_testValue--
    }
    strafeLeft_0() {
    }
    strafeRight_0() {
    }
    paint_1(l_graphics) {
    }
    paintThreed_1(l_graphics) {
    }
}


