; Generated Code Do Not Modify
; package org.allbinary.game.rts.technology

class UnitTechnologySingletonFactory extends JObject {
    f_damage := 0
    f_health := 0
    f_reload := 0
    f_repair := 0
    f_speed := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UnitTechnologySingletonFactory")
            return
        UnitTechnologySingletonFactory.f_instance := UnitTechnologySingletonFactory().jinit_UnitTechnologySingletonFactory_0()
    }

    initFields_UnitTechnologySingletonFactory() {
    }
    static getInstance_0() {
        return UnitTechnologySingletonFactory.f_instance
    }
    jinit_UnitTechnologySingletonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_UnitTechnologySingletonFactory()
        return this
    }
    init_0() {
        this.setDamage_1(0)
        this.setHealth_1(0)
        this.setReload_1(0)
        this.setRepair_1(0)
        this.setSpeed_1(0)
    }
    getDamage_0() {
        return this.f_damage
    }
    setDamage_1(l_damage) {
        this.f_damage := l_damage
    }
    getHealth_0() {
        return this.f_health
    }
    setHealth_1(l_health) {
        this.f_health := l_health
    }
    getReload_0() {
        return this.f_reload
    }
    setReload_1(l_reload) {
        this.f_reload := l_reload
    }
    getRepair_0() {
        return this.f_repair
    }
    setRepair_1(l_repair) {
        this.f_repair := l_repair
    }
    getSpeed_0() {
        return this.f_speed
    }
    setSpeed_1(l_speed) {
        this.f_speed := l_speed
    }
}


