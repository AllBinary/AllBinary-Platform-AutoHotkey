; Generated Code Do Not Modify
; package org.allbinary.media.image.analysis

class ImageColorRangeResults extends JObject {
    f_colorRangeInterface := JNull
    f_matchingPixelsChecked := 0
    f_totalPixelsChecked := 0

    initFields_ImageColorRangeResults() {
    }
    jinit_ImageColorRangeResults_0() {
        this.jinit_JObject_0()
        this.initFields_ImageColorRangeResults()
        this.setColorRangeInterface_1(ColorRange().jinit_ColorRange_0())
        return this
    }
    getColorRangeInterface_0() {
        return this.f_colorRangeInterface
    }
    setColorRangeInterface_1(l_colorRangeInterface) {
        this.f_colorRangeInterface := l_colorRangeInterface
    }
    getMatchingPixelsChecked_0() {
        return this.f_matchingPixelsChecked
    }
    setMatchingPixelsChecked_1(l_matchingPixelsChecked) {
        this.f_matchingPixelsChecked := l_matchingPixelsChecked
    }
    addMatchingPixelsChecked_0() {
        this.f_matchingPixelsChecked++
    }
    getTotalPixelsChecked_0() {
        return this.f_totalPixelsChecked
    }
    addTotalPixelsChecked_0() {
        this.f_totalPixelsChecked++
    }
    setTotalPixelsChecked_1(l_totalPixelsChecked) {
        this.f_totalPixelsChecked := l_totalPixelsChecked
    }
    getPercent_0() {
        return (JR.f32(JR.fdiv(JR.f32(this.getMatchingPixelsChecked_0()), JR.f32(this.getTotalPixelsChecked_0()))))
    }
}


