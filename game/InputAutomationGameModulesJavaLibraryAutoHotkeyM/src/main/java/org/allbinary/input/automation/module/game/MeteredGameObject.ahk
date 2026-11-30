; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game

class MeteredGameObject extends JObject {
    static jinterfaces := " MeteredGameObjectInterface "
    f_ratios := JNull
    f_good := false
    f_dropping := false
    f_minX := JNull
    f_maxX := JNull
    f_y := JNull
    f_size := JNull
    f_RATIOS_LABEL := JNull
    f_IS_GOOD_LABEL := JNull
    f_IS_DROPPPING_LABEL := JNull

    initFields_MeteredGameObject() {
        this.f_good := false
        this.f_dropping := false
        this.f_RATIOS_LABEL := "Ratios: "
        this.f_IS_GOOD_LABEL := "isGood: "
        this.f_IS_DROPPPING_LABEL := "isDropping: "
    }
    jinit_MeteredGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y) {
        this.jinit_JObject_0()
        this.initFields_MeteredGameObject()
        this.setRatios_1(JR.newArray(l_bufferedImage.Length, JNull))
        this.setMinX_1(l_minX)
        this.setMaxX_1(l_maxX)
        this.setY_1(l_y)
        this.setSize_1((l_maxX - l_minX))
        l_index := 0
        jforN67255 := true
        while ((jforN67255 ? (jforN67255 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImage.Length))) {
            l_nominator := GraphicsAnalysisUtil.getNominator_4(l_bufferedImage[l_index + 1], this.getMinX_0(), this.getMaxX_0(), this.getY_0())
            this.getRatios_0()[l_index + 1] := JR.fdiv(l_nominator, this.getSize_0())
        }
        if ((this.getRatios_0()[JR.i32(l_bufferedImage.Length - 1) + 1].doubleValue_0() > Float(JR.f32(0.93)))) {
            this.setGood_1(true)
        } else {
            this.setGood_1(false)
        }
        if ((this.getRatios_0()[JR.i32(l_bufferedImage.Length - 1) + 1].doubleValue_0() < this.getRatios_0()[1].doubleValue_0())) {
            this.setDropping_1(true)
        } else {
            this.setDropping_1(false)
        }
        return this
    }
    isGood_0() {
        return this.f_good
    }
    setGood_1(l_good) {
        this.f_good := l_good
    }
    isDropping_0() {
        return this.f_dropping
    }
    setDropping_1(l_dropping) {
        this.f_dropping := l_dropping
    }
    getRatios_0() {
        return this.f_ratios
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(this.f_RATIOS_LABEL)
        l_index := 0
        jforN68318 := true
        while ((jforN68318 ? (jforN68318 := false, true) : (l_index++, true)) && ((l_index < this.getRatios_0().Length))) {
            l_stringBuffer.append_1(this.getRatios_0()[l_index + 1].toString_0())
            if ((l_index < JR.i32(this.getRatios_0().Length - 1))) {
                l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
            }
        }
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(this.f_IS_GOOD_LABEL)
        l_stringBuffer.appendboolean_1(this.isGood_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(this.f_IS_DROPPPING_LABEL)
        l_stringBuffer.appendboolean_1(this.isDropping_0())
        return l_stringBuffer.toString_0()
    }
    setRatios_1(l_ratios) {
        this.f_ratios := l_ratios
    }
    getMinX_0() {
        return this.f_minX
    }
    setMinX_1(l_minX) {
        this.f_minX := l_minX
    }
    getMaxX_0() {
        return this.f_maxX
    }
    setMaxX_1(l_maxX) {
        this.f_maxX := l_maxX
    }
    getY_0() {
        return this.f_y
    }
    setY_1(l_y) {
        this.f_y := l_y
    }
    getSize_0() {
        return this.f_size
    }
    setSize_1(l_size) {
        this.f_size := l_size
    }
}


