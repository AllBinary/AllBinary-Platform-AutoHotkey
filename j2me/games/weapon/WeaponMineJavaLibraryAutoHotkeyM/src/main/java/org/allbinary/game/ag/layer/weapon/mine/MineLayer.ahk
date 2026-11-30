; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.weapon.mine

class MineLayer extends SimpleWeaponLayer {
    f_viewPositionEventHandler := JNull
    static f_NAME := "MineLayer"

    initFields_MineLayer() {
        this.f_viewPositionEventHandler := ViewPositionEventHandler.getInstance_0()
    }
    jinit_MineLayer_1(l_viewPosition) {
        this.jinit_SimpleWeaponLayer_8(MineLayer.f_NAME, RemoteInfo.f_REMOTE_INFO, JR.i32(-(1)), NoMovementFactory.getInstance_0().getMovmentInstance_0(), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(MineWeaponResources.getInstance_0().f_RESOURCE).getInstance_1(0), SimpleWeaponLayer.createDestroyed_0(), Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 10, 10), l_viewPosition)
        this.initFields_MineLayer()
        return this
    }
    initXYZ_3(l_x, l_y, l_z) {
        this.setPosition_3(JR.i32(l_x + 5), JR.i32(l_y + 5), l_z)
        this.f_viewPositionEventHandler.addListener_1(this)
        SecondaryPlayerQueueFactory.getInstance_0().add_1(DropWeaponSound.getInstance_0())
    }
    damage_2(l_damage, l_damageType) {
        this.f_totalDamage := JR.i32(this.getInitDamage_0() + 1)
    }
    getDamage_1(l_damageType) {
        super.getDamage_1(l_damageType)
        return this.getInitDamage_0()
    }
    setDestroyed_1(l_destroyed) {
        super.setDestroyed_1(l_destroyed)
        if (this.isDestroyed_0()) {
            this.f_viewPositionEventHandler.removeListener_1(this)
        }
    }
}


