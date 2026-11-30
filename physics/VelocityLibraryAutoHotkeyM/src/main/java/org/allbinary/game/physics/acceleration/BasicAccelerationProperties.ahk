; Generated Code Do Not Modify
; package org.allbinary.game.physics.acceleration

class BasicAccelerationProperties extends JObject {
    f_forward := 0
    f_reverse := 0

    initFields_BasicAccelerationProperties() {
    }
    jinit_BasicAccelerationProperties_2(l_forward, l_reverse) {
        this.jinit_JObject_0()
        this.initFields_BasicAccelerationProperties()
        this.setForward_1(l_forward)
        this.setReverse_1(l_reverse)
        return this
    }
    setReverse_1(l_reverse) {
        this.f_reverse := l_reverse
    }
    getReverse_0() {
        return this.f_reverse
    }
    setForward_1(l_forward) {
        this.f_forward := l_forward
    }
    getForward_0() {
        return this.f_forward
    }
}


