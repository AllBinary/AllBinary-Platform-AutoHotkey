; Generated Code Do Not Modify
; package org.allbinary.game.combat.weapon

class SimpleWeaponProperties extends JObject {
    f_damage := 0
    f_dissipation := 0
    f_range := 0

    initFields_SimpleWeaponProperties() {
    }

    jinit_SimpleWeaponProperties_0() {
        this.jinit_JObject_0()
        this.initFields_SimpleWeaponProperties()
        return this
    }
    set_1(l_simpleWeaponProperties) {
        this.setDamage_1(l_simpleWeaponProperties.getDamage_0())
        this.setDissipation_1(l_simpleWeaponProperties.getDissipation_0())
        this.setRange_1(l_simpleWeaponProperties.getRange_0())
    }
    setDamage_1(l_damage) {
        this.f_damage := l_damage
    }
    getDamage_0() {
        return this.f_damage
    }
    setDissipation_1(l_dissipation) {
        this.f_dissipation := l_dissipation
    }
    getDissipation_0() {
        return this.f_dissipation
    }
    getRange_0() {
        return this.f_range
    }
    setRange_1(l_range) {
        this.f_range := l_range
    }
}


