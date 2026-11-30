; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class TempExplosionWeaponLayer extends SimpleWeaponLayer {
    f_weaponProperties := JNull
    f_timeDelayHelper := JNull

    initFields_TempExplosionWeaponLayer() {
        this.f_weaponProperties := WeaponProperties().jinit_WeaponProperties_5((-(1)), (-(1)), 0, 1000, JR.i16(0))
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
    }
    jinit_TempExplosionWeaponLayer_6(l_name, l_movement, l_animationInterface, l_rectangle, l_viewPosition, l_timeDelay) {
        this.jinit_SimpleWeaponLayer_8(l_name, RemoteInfo.f_REMOTE_INFO, JR.i32(-(1)), l_movement, l_animationInterface, SimpleWeaponLayer.createDestroyed_0(), l_rectangle, l_viewPosition)
        this.initFields_TempExplosionWeaponLayer()
        this.f_timeDelayHelper.f_delay := l_timeDelay
        return this
    }
    processTick_1(l_allBinaryLayerManager) {
        if (this.f_timeDelayHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
            this.getCollidableInferface_0().collide_2(this, this)
            this.f_totalDamage := JR.i32(this.getInitDamage_0() + 1)
        }
        super.processTick_1(l_allBinaryLayerManager)
    }
}


