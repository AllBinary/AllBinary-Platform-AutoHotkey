; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game

class HitPointGameObject extends MeteredGameObject {
    static jinterfaces := " HitPointGameObjectInterface "
    f_damaged := false
    f_closeDeath := false
    f_HP_LABEL := JNull
    f_IS_DAMAGED_LABEL := JNull
    f_IS_CLOSE_DEATH_LABEL := JNull

    initFields_HitPointGameObject() {
        this.f_damaged := false
        this.f_closeDeath := false
        this.f_HP_LABEL := "HP: "
        this.f_IS_DAMAGED_LABEL := "isDamaged: "
        this.f_IS_CLOSE_DEATH_LABEL := "isCloseDeath: "
    }
    jinit_HitPointGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y) {
        this.jinit_MeteredGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y)
        this.initFields_HitPointGameObject()
        if ((this.getRatios_0()[JR.i32(l_bufferedImage.Length - 1) + 1].doubleValue_0() < Float(JR.f32(1.0)))) {
            this.setDamaged_1(true)
        } else {
            this.setDamaged_1(false)
        }
        if ((this.getRatios_0()[JR.i32(l_bufferedImage.Length - 1) + 1].doubleValue_0() > Float(JR.f32(0.25)))) {
            this.f_closeDeath := false
        } else {
            this.f_closeDeath := true
        }
        return this
    }
    isMoreThan_1(l_aFloat) {
        if ((this.getRatios_0()[JR.i32(this.getRatios_0().Length - 1) + 1].doubleValue_0() > Float(l_aFloat))) {
            return true
        } else {
            return false
        }
    }
    isCloseDeath_0() {
        return this.f_closeDeath
    }
    setCloseDeath_1(l_closeDeath) {
        this.f_closeDeath := l_closeDeath
    }
    isDamaged_0() {
        return this.f_damaged
    }
    setDamaged_1(l_damaged) {
        this.f_damaged := l_damaged
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_HP_LABEL)
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(this.f_IS_DAMAGED_LABEL)
        l_stringBuffer.appendboolean_1(this.isDamaged_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(this.f_IS_CLOSE_DEATH_LABEL)
        l_stringBuffer.appendboolean_1(this.isCloseDeath_0())
        return l_stringBuffer.toString_0()
    }
}


