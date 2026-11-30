; Generated Code Do Not Modify
; package org.allbinary.game.combat.damage

class DamageFloaters extends Paintable {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "DamageFloaters")
            return
        DamageFloaters.f_SINGLETON := DamageFloaters().jinit_DamageFloaters_0()
    }

    initFields_DamageFloaters() {
    }

    jinit_DamageFloaters_0() {
        this.jinit_Paintable_0()
        this.initFields_DamageFloaters()
        return this
    }
    static getInstance_0() {
        return DamageFloaters.f_SINGLETON
    }
    add_1(l_damage) {
    }
}


