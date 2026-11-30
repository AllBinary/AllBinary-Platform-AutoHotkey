; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparisonResultsEvent extends AllBinaryEventObject {
    f_imageComparisonResult := JNull

    initFields_ImageComparisonResultsEvent() {
    }
    jinit_ImageComparisonResultsEvent_2(l_anyType, l_imageComparisonInfo) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_ImageComparisonResultsEvent()
        this.setImageComparisonResult_1(l_imageComparisonInfo)
        return this
    }
    getImageComparisonResult_0() {
        return this.f_imageComparisonResult
    }
    setImageComparisonResult_1(l_imageComparisonResult) {
        this.f_imageComparisonResult := l_imageComparisonResult
    }
}


