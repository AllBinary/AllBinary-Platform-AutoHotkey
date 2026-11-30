; Generated Code Do Not Modify
; package org.allbinary.game.part.weapon

class ArcedMultiBeamWeaponPart extends BasicWeaponPart {
    f_weaponLayerCircularStaticPool := JNull
    f_total := 0
    f_TOTAL_ANGLE := 0

    initFields_ArcedMultiBeamWeaponPart() {
        this.f_TOTAL_ANGLE := JR.d2i(AngleFactory.getInstance_0().f_TOTAL_ANGLE)
    }
    jinit_ArcedMultiBeamWeaponPart_7(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) {
        this.jinit_BasicWeaponPart_5(l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
        this.initFields_ArcedMultiBeamWeaponPart()
        this.f_total := l_total
        this.f_weaponLayerCircularStaticPool := l_weaponLayerCircularStaticPool
        return this
    }
    processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) {
        l_increment := JR.i16((JR.idiv((JR.i32(this.f_total - 1)), this.f_TOTAL_ANGLE)))
        l_minAngle := JR.i16((JR.i32(l_angle - (((JR.i32(l_increment * this.f_total)) >> ((1) & 31))))))
        l_next := 0
        l_weaponLayer := JNull
        l_index := 0
        jforN73852 := true
        while ((jforN73852 ? (jforN73852 := false, true) : (l_index++, true)) && ((l_index < this.f_total))) {
            l_weaponLayer := this.f_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(this.getOwnerLayerInterface_0(), this.f_relativeRelationship.getX_0(), this.f_relativeRelationship.getY_0(), 0, (JR.i32(l_minAngle + l_increment)), l_otherAngle, l_weaponProperties, l_scoreableInterface)
            l_allbinaryLayerManager.append_1(l_weaponLayer)
            l_next := JR.i32(l_next + l_increment)
        }
    }
}


