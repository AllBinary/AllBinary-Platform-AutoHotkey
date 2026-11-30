; Generated Code Do Not Modify
; package org.allbinary.game.part.weapon

class StraightMultiProjectileWeaponPart extends BasicWeaponPart {
    f_weaponLayerCircularStaticPool := JNull
    f_total := 0
    f_noDecimalTrigTable := JNull

    initFields_StraightMultiProjectileWeaponPart() {
        this.f_noDecimalTrigTable := NoDecimalTrigTable.getInstance_0()
    }
    static createStraightMultiProjectileWeaponPart_2(l_animationInterface, l_weaponLayerCircularStaticPool) {
        return StraightMultiProjectileWeaponPart().jinit_StraightMultiProjectileWeaponPart_7(l_animationInterface, AllBinaryLayer.f_NULL_ALLBINARY_LAYER, l_weaponLayerCircularStaticPool, 2, WeaponProperties.f_NULL_WEAPON_PROPERTIES, NoScoreable.getInstance_0(), RelativeRelationship.f_NULL_RELATIVE_RELATIONSHIP)
    }
    jinit_StraightMultiProjectileWeaponPart_7(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) {
        this.jinit_BasicWeaponPart_5(l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
        this.initFields_StraightMultiProjectileWeaponPart()
        this.f_total := l_total
        this.f_weaponLayerCircularStaticPool := l_weaponLayerCircularStaticPool
        return this
    }
    processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) {
        l_sourceLayerInterface := this.getOwnerLayerInterface_0()
        l_reducedWidth := (JR.idiv(JR.i32(l_sourceLayerInterface.getWidth_0() * 8), 10))
        l_halfWidth := ((l_reducedWidth >> ((1) & 31)))
        l_x := this.f_relativeRelationship.getX_0()
        l_y := this.f_relativeRelationship.getY_0()
        l_sine := 0
        l_beamX := 0
        l_cosine := 0
        l_beamY := 0
        l_weaponLayer := JNull
        l_increment := JR.idiv(l_reducedWidth, (JR.i32(this.f_total - 1)))
        l_next := JR.i32(-(l_halfWidth))
        l_index := 0
        jforN74360 := true
        while ((jforN74360 ? (jforN74360 := false, true) : (l_index++, true)) && ((l_index < this.f_total))) {
            l_sine := ((l_next * this.f_noDecimalTrigTable.sin_1(l_angle)))
            l_beamX := JR.i32((JR.ldiv(l_sine, this.f_noDecimalTrigTable.f_SCALE)))
            l_cosine := ((l_next * this.f_noDecimalTrigTable.cos_1(l_angle)))
            l_beamY := JR.i32(-(JR.i32((JR.ldiv(l_cosine, this.f_noDecimalTrigTable.f_SCALE)))))
            l_weaponLayer := this.f_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(l_sourceLayerInterface, JR.i32(l_x + l_beamX), JR.i32(l_y + l_beamY), 0, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface)
            l_allbinaryLayerManager.append_1(l_weaponLayer)
            l_next := JR.i32(l_next + l_increment)
        }
    }
}


