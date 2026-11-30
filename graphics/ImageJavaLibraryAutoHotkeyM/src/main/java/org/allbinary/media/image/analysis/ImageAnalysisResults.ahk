; Generated Code Do Not Modify
; package org.allbinary.media.image.analysis

class ImageAnalysisResults extends JObject {
    f_imageColorRangeResults := JNull
    f_imageColorResults := JNull
    f_averageAmbientLevel := 0.0

    initFields_ImageAnalysisResults() {
    }
    jinit_ImageAnalysisResults_0() {
        this.jinit_JObject_0()
        this.initFields_ImageAnalysisResults()
        this.f_imageColorRangeResults := ImageColorRangeResults().jinit_ImageColorRangeResults_0()
        this.f_imageColorResults := ImageColorResults().jinit_ImageColorResults_0()
        return this
    }
    getImageColorRangeResults_0() {
        return this.f_imageColorRangeResults
    }
    setImageColorRangeResults_1(l_imageColorRangeResults) {
        this.f_imageColorRangeResults := l_imageColorRangeResults
    }
    getAverageAmbientLevel_0() {
        return this.f_averageAmbientLevel
    }
    setAverageAmbientLevel_1(l_averageAmbientLevel) {
        this.f_averageAmbientLevel := l_averageAmbientLevel
    }
    getImageColorResults_0() {
        return this.f_imageColorResults
    }
    setImageColorResults_1(l_imageColorResults) {
        this.f_imageColorResults := l_imageColorResults
    }
}


