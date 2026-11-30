; Generated Code Do Not Modify
; package org.allbinary.game.layer.capital

class HudCapital extends Capital {
    f_capitalGraphic := JNull

    initFields_HudCapital() {
    }
    jinit_HudCapital_1(l_moneyGraphic) {
        this.jinit_Capital_0()
        this.initFields_HudCapital()
        this.f_capitalGraphic := l_moneyGraphic
        return this
    }
    removeMoney_1(l_points) {
        super.removeMoney_1(l_points)
        this.f_capitalGraphic.reduce_1(l_points)
    }
    getTotalMoney_0() {
        return this.f_capitalGraphic.get_0()
    }
    addMoney_1(l_points) {
        super.addMoney_1(l_points)
        this.f_capitalGraphic.add_1(l_points)
    }
}


