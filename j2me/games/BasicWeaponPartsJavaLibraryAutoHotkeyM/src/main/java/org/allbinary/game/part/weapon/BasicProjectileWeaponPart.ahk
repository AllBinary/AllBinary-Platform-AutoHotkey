; Generated Code Do Not Modify
; package org.allbinary.game.part.weapon

class BasicProjectileWeaponPart extends BasicWeaponPart {
    f_weaponLayerCircularStaticPool := JNull

    initFields_BasicProjectileWeaponPart() {
    }
    static createBasicProjectileWeaponPart_2(l_animationInterface, l_weaponLayerCircularStaticPool) {
        return BasicProjectileWeaponPart().jinit_BasicProjectileWeaponPart_6(l_animationInterface, AllBinaryLayer.f_NULL_ALLBINARY_LAYER, l_weaponLayerCircularStaticPool, WeaponProperties.f_NULL_WEAPON_PROPERTIES, NoScoreable.getInstance_0(), RelativeRelationship.f_NULL_RELATIVE_RELATIONSHIP)
    }
    jinit_BasicProjectileWeaponPart_6(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) {
        this.jinit_BasicWeaponPart_5(l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
        this.initFields_BasicProjectileWeaponPart()
        this.f_weaponLayerCircularStaticPool := l_weaponLayerCircularStaticPool
        return this
    }
    processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) {
        l_weaponLayer := this.f_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(this.getOwnerLayerInterface_0(), this.f_relativeRelationship.getX_0(), this.f_relativeRelationship.getY_0(), this.f_relativeRelationship.getZ_0(), l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface)
        l_allbinaryLayerManager.append_1(l_weaponLayer)
    }
}


