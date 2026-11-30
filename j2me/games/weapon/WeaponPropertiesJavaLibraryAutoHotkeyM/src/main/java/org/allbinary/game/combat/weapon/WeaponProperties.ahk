; Generated Code Do Not Modify
; package org.allbinary.game.combat.weapon

class WeaponProperties extends SimpleWeaponProperties {
    f_reloadTime := 0
    f_targetingTime := 0
    f_speed := JNull
    f_MAX := 0
    f_ZERO := 0
    static f_NULL_WEAPON_PROPERTIES := JNull
    static f_messageSent := false
    static f_DAMAGE := "Damage: "
    static f_RANGE := "Range: "
    static f_RELOAD := "Reload: "

    static __New() {
        if (this.Prototype.__Class != "WeaponProperties")
            return
        WeaponProperties.f_NULL_WEAPON_PROPERTIES := WeaponProperties().jinit_WeaponProperties_5(0, 0, 0, 0, JR.i16(0))
    }

    initFields_WeaponProperties() {
        this.f_speed := BasicDecimal.f_ZERO_BIGDECIMAL
        this.f_MAX := 10240
        this.f_ZERO := 0
    }
    jinit_WeaponProperties_5(l_reloadTime, l_targetingTime, l_speed, l_damage, l_dissipation) {
        this.jinit_SimpleWeaponProperties_0()
        this.initFields_WeaponProperties()
        if ((((l_speed < this.f_MAX) && (l_speed != 0)) && (!WeaponProperties.f_messageSent))) {
            l_MESSAGE := "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: "
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(l_MESSAGE).appendlong_1(l_speed).toString_0(), this, l_commonStrings.f_CONSTRUCTOR)
            WeaponProperties.f_messageSent := true
        }
        this.setReloadTime_1(l_reloadTime)
        this.setTargetingTime_1(l_targetingTime)
        this.setDamage_1(l_damage)
        this.setDissipation_1(l_dissipation)
        this.setSpeed_1(BasicDecimal().jinit_BasicDecimal_1(l_speed))
        if ((l_dissipation != this.f_ZERO)) {
            l_unscaledDamage := (this.f_speed.getUnscaled_0() * l_damage)
            l_scaledDissipation := JR.i32(l_dissipation * this.f_speed.getScaledFactorValue_0())
            l_value := (JR.ldiv(l_unscaledDamage, l_scaledDissipation))
            this.setRange_1(JR.idiv(JR.i32(((l_value * 9))), 10))
        }
        return this
    }
    setReloadTime_1(l_reloadTime) {
        this.f_reloadTime := l_reloadTime
    }
    getReloadTime_0() {
        return this.f_reloadTime
    }
    setTargetingTime_1(l_targetingTime) {
        this.f_targetingTime := l_targetingTime
    }
    getTargetingTime_0() {
        return this.f_targetingTime
    }
    getSpeed_0() {
        return this.f_speed
    }
    setSpeed_1(l_speed) {
        this.f_speed := l_speed
    }
    getDamageI_1(l_range) {
        return JR.i32(this.getDamage_0() - (JR.idiv((JR.i32(this.getDissipation_0() * l_range)), this.f_speed.getScaled_0())))
    }
    toStringArray_0() {
        l_index := 0
        l_stringArray := JR.newArray(3, JNull)
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringArray[(l_index++) + 1] := l_stringBuffer.append_1(WeaponProperties.f_DAMAGE).appendint_1(this.getDamage_0()).toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringArray[(l_index++) + 1] := l_stringBuffer.append_1(WeaponProperties.f_RANGE).appendint_1(this.getRange_0()).toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringArray[(l_index++) + 1] := l_stringBuffer.append_1(WeaponProperties.f_RELOAD).appendlong_1(this.getReloadTime_0()).toString_0()
        return l_stringArray
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(WeaponProperties.f_DAMAGE).appendint_1(this.getDamage_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(WeaponProperties.f_RANGE).appendint_1(this.getRange_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(WeaponProperties.f_RELOAD).appendlong_1(this.getReloadTime_0())
        return l_stringBuffer.toString_0()
    }
}


