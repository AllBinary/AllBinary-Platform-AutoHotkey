; Generated Code Do Not Modify
; package org.allbinary.media.image.analysis

class ImageColorResults extends JObject {
    f_colorRange := JNull
    f_colorAverage := JNull

    initFields_ImageColorResults() {
    }
    jinit_ImageColorResults_0() {
        this.jinit_JObject_0()
        this.initFields_ImageColorResults()
        this.setColorRange_1(ColorRange().jinit_ColorRange_0())
        this.getColorRange_0().setMaxRed_1(JR.i32(-(1)))
        this.getColorRange_0().setMaxGreen_1(JR.i32(-(1)))
        this.getColorRange_0().setMaxBlue_1(JR.i32(-(1)))
        this.getColorRange_0().setMinRed_1(256)
        this.getColorRange_0().setMinGreen_1(256)
        this.getColorRange_0().setMinBlue_1(256)
        this.setColorAverage_1(ColorAverage().jinit_ColorAverage_0())
        return this
    }
    getColorRange_0() {
        return this.f_colorRange
    }
    setColorRange_1(l_colorRange) {
        this.f_colorRange := l_colorRange
    }
    getColorAverage_0() {
        return this.f_colorAverage
    }
    setColorAverage_1(l_colorAverage) {
        this.f_colorAverage := l_colorAverage
    }
}


