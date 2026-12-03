; Generated Code Do Not Modify
; package org.allbinary.game.health

class HealthInterface extends JObject {

    jinit_HealthInterface_0() {
        return this
    }
    isAlive_0() {
        throw JR.abstractMethod("isAlive")
    }
    damage_1(l_ahealth) {
        throw JR.abstractMethod("damage")
    }
    heal_1(l_ahealth) {
        throw JR.abstractMethod("heal")
    }
    healMax_0() {
        throw JR.abstractMethod("healMax")
    }
    getMaxHealth_0() {
        throw JR.abstractMethod("getMaxHealth")
    }
    setMaxHealth_1(l_maxHealth) {
        throw JR.abstractMethod("setMaxHealth")
    }
    getHealth_0() {
        throw JR.abstractMethod("getHealth")
    }
    addListener_1(l_healthListenerInterface) {
        throw JR.abstractMethod("addListener")
    }
}


