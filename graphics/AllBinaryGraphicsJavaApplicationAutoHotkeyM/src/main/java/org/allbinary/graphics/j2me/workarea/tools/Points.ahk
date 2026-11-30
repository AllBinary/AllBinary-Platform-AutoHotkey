; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class Points extends JObject {
    static jinterfaces := " PointsInterface "
    f_pointVector := JNull

    initFields_Points() {
    }
    jinit_Points_0() {
        this.jinit_JObject_0()
        this.initFields_Points()
        this.f_pointVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    init_0() {
        this.f_pointVector.clear_0()
    }
    getPoints_0() {
        return this.f_pointVector
    }
    addPoints_1(l_vector) {
        this.f_pointVector.addAll2_1(l_vector)
    }
    isValid_0() {
        if ((this.f_pointVector.size_0() > 1)) {
            return true
        } else {
            return false
        }
    }
    getSize_0() {
        return this.f_pointVector.size_0()
    }
}


