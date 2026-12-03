; Generated Code Do Not Modify
; package org.allbinary.game.combat.damage

class DamageableInterface extends JObject {
    static jinterfaces := " NamedInterface "

    jinit_DamageableInterface_0() {
        return this
    }
    damage_2(l_damage, l_damageType) {
        throw JR.abstractMethod("damage")
    }
    getDamage_1(l_damageType) {
        throw JR.abstractMethod("getDamage")
    }
}


