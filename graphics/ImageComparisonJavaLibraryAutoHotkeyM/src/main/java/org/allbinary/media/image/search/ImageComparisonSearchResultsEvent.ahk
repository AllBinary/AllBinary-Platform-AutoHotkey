; Generated Code Do Not Modify
; package org.allbinary.media.image.search

class ImageComparisonSearchResultsEvent extends AllBinaryEventObject {
    f_imageComparisonSearch := JNull

    initFields_ImageComparisonSearchResultsEvent() {
    }
    jinit_ImageComparisonSearchResultsEvent_2(l_anyType, l_imageComparisonSearch) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_ImageComparisonSearchResultsEvent()
        this.setImageComparisonSearch_1(l_imageComparisonSearch)
        return this
    }
    getImageComparisonSearch_0() {
        return this.f_imageComparisonSearch
    }
    setImageComparisonSearch_1(l_imageComparisonSearch) {
        this.f_imageComparisonSearch := l_imageComparisonSearch
    }
}


