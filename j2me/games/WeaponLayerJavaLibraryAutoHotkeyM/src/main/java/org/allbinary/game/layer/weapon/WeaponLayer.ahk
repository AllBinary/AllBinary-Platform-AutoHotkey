; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class WeaponLayer extends MultiPlayerGameLayer {
    static jinterfaces := " TickableInterface "
    f_animationInterface := JNull
    f_initAnimationInterface := JNull
    f_destroyedAnimationInterface := JNull
    f_sourceLayerInterface := JNull
    f_totalDamage := 0
    f_initDamage := 0
    f_destroyed := false
    f_scoreableInterface := JNull
    f_movement := JNull
    f_weaponProperties := JNull
    f_multiPlayerType := 0
    f_collidableWeaponBehavior := JNull

    initFields_WeaponLayer() {
        this.f_animationInterface := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_sourceLayerInterface := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
        this.f_destroyed := true
        this.f_scoreableInterface := NoScoreable.getInstance_0()
        this.f_weaponProperties := WeaponProperties.f_NULL_WEAPON_PROPERTIES
        this.f_collidableWeaponBehavior := CollidableWeaponBehavior.getNullInstance_0()
    }
    jinit_WeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition) {
        this.jinit_MultiPlayerGameLayer_5(l_remoteInfo, BasicGroupFactory.getInstance_0().f_NONE_ARRAY, l_name, l_rectangle, l_viewPosition)
        this.initFields_WeaponLayer()
        this.f_initAnimationInterface := l_animationInterface
        this.setAnimationInterface_1(l_animationInterface)
        this.f_destroyedAnimationInterface := l_destroyedAnimationInterface
        this.f_movement := l_movement
        this.f_multiPlayerType := l_multiPlayerType
        return this
    }
    setCollidableInferface_1(l_collidableInferface) {
        super.setCollidableInferface_1(l_collidableInferface)
        this.f_collidableWeaponBehavior := this.getCollidableInferface_0()
    }
    initXYZ_3(l_x, l_y, l_z) {
        this.f_x := l_x
        this.f_y := l_y
        this.f_z := l_z
    }
    init_5(l_sourceLayerInterface, l_angle, l_otherAngle, l_weaponProperties, l_scoreable) {
        this.setWeaponPropertiesP_1(l_weaponProperties)
        this.setReadyForExplosion_1(false)
        this.setAnimationInterface_1(this.getInitAnimationInterfaceP_0())
        this.setOwnerLayerInterface_1(l_sourceLayerInterface)
        this.f_collidableWeaponBehavior.init_1(l_sourceLayerInterface)
        this.setGroupInterfaces_0()
        if ((l_scoreable != JNull)) {
            this.f_scoreableInterface := l_scoreable
        }
        this.f_totalDamage := 0
        this.f_initDamage := l_weaponProperties.getDamage_0()
        this.setDestroyed_1(false)
        this.f_movement.init_3(l_weaponProperties.getSpeed_0(), l_angle, l_otherAngle)
    }
    setGroupInterfaces_0() {
        l_basicGroupFactory := BasicGroupFactory.getInstance_0()
        if ((JR.eq(this.f_sourceLayerInterface.getGroupInterface_0()[1], l_basicGroupFactory.f_ENEMY))) {
            this.setGroupInterface_1(l_basicGroupFactory.f_ENEMY_ARRAY)
        } else {
            this.setGroupInterface_1(this.f_sourceLayerInterface.getGroupInterface_0())
        }
    }
    processTick_1(l_allBinaryLayerManager) {
        if ((this.isExhausted_0() && (!this.isDestroyed_0()))) {
            if (this.isReadyForExplosion_0()) {
                l_indexedAnimationInterface := this.getAnimationInterface_0()
                l_currentFrame := l_indexedAnimationInterface.getFrame_0()
                if ((l_currentFrame < JR.i32(l_indexedAnimationInterface.getAnimationSize_0() - 1))) {
                    l_indexedAnimationInterface.nextFrame_0()
                } else {
                    this.setDestroyed_1(true)
                }
            } else {
                l_collidableWeaponBehavior := this.getCollidableInferface_0()
                if (l_collidableWeaponBehavior.isCollided_0()) {
                    this.setAnimationInterface_1(this.f_destroyedAnimationInterface)
                    this.getMovement_0().stop_0()
                    this.setReadyForExplosion_1(true)
                } else {
                    this.setDestroyed_1(true)
                }
            }
        }
        this.f_movement.process_1(this)
        this.f_totalDamage := JR.i32(this.f_totalDamage + this.f_weaponProperties.getDissipation_0())
    }
    isDestroyed_0() {
        return this.f_destroyed
    }
    damage_2(l_damage, l_damageType) {
        this.f_totalDamage := JR.i32(this.f_totalDamage + JR.i32(l_damage * l_damage))
    }
    givePoints_1(l_total) {
        this.f_scoreableInterface.addPoints_1(JR.i32(GameConfigurationUtil.getInstance_0().getCompetitionValue_0() * l_total))
    }
    isExhausted_0() {
        if (((this.f_totalDamage > this.getInitDamage_0()) || (this.f_totalDamage < 0))) {
            return true
        } else {
            return false
        }
    }
    getDamage_1(l_damageType) {
        if ((!this.isExhausted_0())) {
            l_total := JR.i32(this.getInitDamage_0() - this.f_totalDamage)
            this.givePoints_1(l_total)
            return l_total
        }
        return 0
    }
    setDestroyed_1(l_destroyed) {
        this.f_destroyed := l_destroyed
        if (this.isDestroyed_0()) {
            this.f_scoreableInterface := NoScoreable.getInstance_0()
            DestroyedLayerProcessor.getInstance_0().add_1(this)
        }
    }
    getInitDamage_0() {
        return this.f_initDamage
    }
    setAnimationInterface_1(l_animationInterface) {
        this.f_animationInterface := l_animationInterface
    }
    getAnimationInterface_0() {
        return this.f_animationInterface
    }
    getInitAnimationInterfaceP_0() {
        return this.f_initAnimationInterface
    }
    setInitAnimationInterfaceP_1(l_initAnimationInterface) {
        this.f_initAnimationInterface := l_initAnimationInterface
    }
    getDestroyedAnimationInterface_0() {
        return this.f_destroyedAnimationInterface
    }
    getOwnerLayerInterface_0() {
        return this.f_sourceLayerInterface
    }
    setOwnerLayerInterface_1(l_sourceLayerInterface) {
        this.f_sourceLayerInterface := l_sourceLayerInterface
    }
    paint_1(l_graphics) {
        l_viewPosition := this.getViewPosition_0()
        this.f_animationInterface.paintXY_3(l_graphics, JR.i32(l_viewPosition.getX_0() - this.getHalfWidth_0()), JR.i32(l_viewPosition.getY_0() - this.getHalfHeight_0()))
    }
    paintThreed_1(l_graphics) {
        l_viewPosition := this.getViewPosition_0()
        this.f_animationInterface.paintThreedXYZ_4(l_graphics, JR.i32(l_viewPosition.getX_0() - this.getHalfWidth_0()), JR.i32(l_viewPosition.getY_0() - this.getHalfHeight_0()), JR.i32(l_viewPosition.getZ_0() - this.getHalfDepth_0()))
    }
    getMovement_0() {
        return this.f_movement
    }
    setMovement_1(l_movement) {
        this.f_movement := l_movement
    }
    getType_0() {
        return WeaponLayer.getStaticType_0()
    }
    static getStaticType_0() {
        return 0
    }
    getMultiPlayerType_0() {
        return this.f_multiPlayerType
    }
    setWeaponPropertiesP_1(l_weaponProperties) {
        this.f_weaponProperties := l_weaponProperties
    }
    getWeaponPropertiesP_0() {
        return this.f_weaponProperties
    }
    implmentsTickableInterface_0() {
        return true
    }
    set_1_GL(l_gl) {
        this.f_initAnimationInterface.set_1(l_gl)
    }
    set_1_CombatProperties(a1) {
        return JR.superCall(MultiPlayerGameLayer, this, "set_1_CombatProperties", "set_1", a1)
    }
    set_1_CombatUpdatePlayer(a1) {
        return JR.superCall(MultiPlayerGameLayer, this, "set_1_CombatUpdatePlayer", "set_1", a1)
    }
    set_1(a1) {
        if (JR.isA(a1, "CombatProperties"))
            return this.set_1_CombatProperties(a1)
        if (JR.isA(a1, "CombatUpdatePlayer"))
            return this.set_1_CombatUpdatePlayer(a1)
        return this.set_1_GL(a1)
    }
}


