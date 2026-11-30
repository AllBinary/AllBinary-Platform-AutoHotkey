; Generated Code Do Not Modify
; package org.allbinary.media.image.analysis

class ColorAverage extends JObject {
    f_avgRed := 0.0
    f_avgGreen := 0.0
    f_avgBlue := 0.0

    initFields_ColorAverage() {
    }
    jinit_ColorAverage_0() {
        this.jinit_JObject_0()
        this.initFields_ColorAverage()
        this.setAvgRed_1(0)
        this.setAvgGreen_1(0)
        this.setAvgBlue_1(0)
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("getAvgRed(): ")
        l_stringBuffer.appendfloat_1(this.getAvgRed_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("getAvgRed(): ")
        l_stringBuffer.appendfloat_1(this.getAvgRed_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("getAvgGreen(): ")
        l_stringBuffer.appendfloat_1(this.getAvgGreen_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        return l_stringBuffer.toString_0()
    }
    getAvgRed_0() {
        return this.f_avgRed
    }
    setAvgRed_1(l_avgRed) {
        this.f_avgRed := l_avgRed
    }
    getAvgGreen_0() {
        return this.f_avgGreen
    }
    setAvgGreen_1(l_avgGreen) {
        this.f_avgGreen := l_avgGreen
    }
    getAvgBlue_0() {
        return this.f_avgBlue
    }
    setAvgBlue_1(l_avgBlue) {
        this.f_avgBlue := l_avgBlue
    }
}


