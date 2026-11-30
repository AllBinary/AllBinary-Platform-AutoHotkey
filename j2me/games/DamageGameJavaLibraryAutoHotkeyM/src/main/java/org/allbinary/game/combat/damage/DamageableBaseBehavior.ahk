; Generated Code Do Not Modify
; package org.allbinary.game.combat.damage

class DamageableBaseBehavior extends JObject {
    static jinterfaces := " DamageableInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DamageableBaseBehavior")
            return
        DamageableBaseBehavior.f_instance := DamageableBaseBehavior().jinit_DamageableBaseBehavior_0()
    }

    initFields_DamageableBaseBehavior() {
    }

    jinit_DamageableBaseBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_DamageableBaseBehavior()
        return this
    }
    static getInstance_0() {
        return DamageableBaseBehavior.f_instance
    }
    getName_0() {
        return JR.getClass(this).getName_0()
    }
    damage_2(l_damage, l_damageType) {
    }
    getDamage_1(l_damageType) {
        return 6000
    }
}


