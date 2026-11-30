; Generated Code Do Not Modify
; package org.allbinary.game.layer.capital

class Capital extends JObject {
    f_value := 0

    initFields_Capital() {
    }
    jinit_Capital_0() {
        this.jinit_JObject_0()
        this.initFields_Capital()
        return this
    }
    getTotalMoney_0() {
        return this.f_value
    }
    removeMoney_1(l_points) {
        this.f_value := JR.i32(this.f_value - l_points)
    }
    addMoney_1(l_points) {
        this.f_value := JR.i32(this.f_value + l_points)
    }
}


