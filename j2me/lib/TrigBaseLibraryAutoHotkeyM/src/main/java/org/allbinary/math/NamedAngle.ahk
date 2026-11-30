; Generated Code Do Not Modify
; package org.allbinary.math

class NamedAngle extends Angle {
    f_name := JNull

    initFields_NamedAngle() {
    }
    jinit_NamedAngle_2(l_angle, l_name) {
        this.jinit_Angle_1(l_angle)
        this.initFields_NamedAngle()
        this.f_name := l_name
        return this
    }
}


