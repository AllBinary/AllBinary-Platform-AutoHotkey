; Generated Code Do Not Modify
; package org.allbinary.game.layer

class Aggression extends JObject {
    f_ram := JNull
    f_projectile := JNull
    f_drops := JNull

    initFields_Aggression() {
        this.f_ram := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
        this.f_projectile := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
        this.f_drops := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    }
    jinit_Aggression_3(l_ram, l_projectile, l_drops) {
        this.jinit_JObject_0()
        this.initFields_Aggression()
        this.setRam_1(l_ram)
        this.setProjectile_1(l_projectile)
        this.setDrops_1(l_drops)
        return this
    }
    getRam_0() {
        return this.f_ram
    }
    setRam_1(l_ram) {
        this.f_ram := l_ram
    }
    getProjectile_0() {
        return this.f_projectile
    }
    setProjectile_1(l_projectile) {
        this.f_projectile := l_projectile
    }
    getDrops_0() {
        return this.f_drops
    }
    setDrops_1(l_drops) {
        this.f_drops := l_drops
    }
}


