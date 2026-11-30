; Generated Code Do Not Modify
; package org.allbinary.media.image.analysis

class ColorRange extends JObject {
    static jinterfaces := " ColorRangeInterface "
    f_minRed := 0
    f_maxRed := 0
    f_minGreen := 0
    f_maxGreen := 0
    f_minBlue := 0
    f_maxBlue := 0

    initFields_ColorRange() {
    }
    jinit_ColorRange_0() {
        this.jinit_JObject_0()
        this.initFields_ColorRange()
        this.f_minRed := 0
        this.f_maxRed := 0
        this.f_minGreen := 0
        this.f_maxGreen := 0
        this.f_minBlue := 0
        this.f_maxBlue := 0
        return this
    }
    getMinRed_0() {
        return this.f_minRed
    }
    setMinRed_1(l_minRed) {
        this.f_minRed := l_minRed
    }
    getMaxRed_0() {
        return this.f_maxRed
    }
    setMaxRed_1(l_maxRed) {
        this.f_maxRed := l_maxRed
    }
    getMinGreen_0() {
        return this.f_minGreen
    }
    setMinGreen_1(l_minGreen) {
        this.f_minGreen := l_minGreen
    }
    getMaxGreen_0() {
        return this.f_maxGreen
    }
    setMaxGreen_1(l_maxGreen) {
        this.f_maxGreen := l_maxGreen
    }
    getMinBlue_0() {
        return this.f_minBlue
    }
    setMinBlue_1(l_minBlue) {
        this.f_minBlue := l_minBlue
    }
    getMaxBlue_0() {
        return this.f_maxBlue
    }
    setMaxBlue_1(l_maxBlue) {
        this.f_maxBlue := l_maxBlue
    }
    isInRange_1(l_color) {
        if (((((((l_color.getRed_0() >= this.getMinRed_0()) && (l_color.getRed_0() <= this.getMaxRed_0())) && (l_color.getGreen_0() >= this.getMinGreen_0())) && (l_color.getGreen_0() <= this.getMaxGreen_0())) && (l_color.getBlue_0() >= this.getMinBlue_0())) && (l_color.getBlue_0() <= this.getMaxBlue_0()))) {
            return true
        } else {
            return false
        }
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("getMinRed(): ")
        l_stringBuffer.appendint_1(this.getMinRed_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("getMaxRed(): ")
        l_stringBuffer.appendint_1(this.getMaxRed_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("getMinGreen(): ")
        l_stringBuffer.appendint_1(this.getMinGreen_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("getMaxGreen(): ")
        l_stringBuffer.appendint_1(this.getMaxGreen_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("getMinBlue(): ")
        l_stringBuffer.appendint_1(this.getMinGreen_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("getMaxBlue(): ")
        l_stringBuffer.appendint_1(this.getMaxBlue_0())
        return l_stringBuffer.toString_0()
    }
}


