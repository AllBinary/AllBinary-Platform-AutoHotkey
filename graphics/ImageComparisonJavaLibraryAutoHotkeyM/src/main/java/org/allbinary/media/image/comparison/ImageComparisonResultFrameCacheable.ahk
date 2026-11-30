; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparisonResultFrameCacheable extends JObject {
    static jinterfaces := " CacheableInterface "
    f_frame := JNull
    f_imageComparisonResult := JNull

    initFields_ImageComparisonResultFrameCacheable() {
    }
    jinit_ImageComparisonResultFrameCacheable_2(l_imageComparisonResult, l_frame) {
        this.jinit_JObject_0()
        this.initFields_ImageComparisonResultFrameCacheable()
        this.setImageComparisonResult_1(l_imageComparisonResult)
        this.f_frame := l_frame
        return this
    }
    getKey_0() {
        return this.f_frame
    }
    getFrame_0() {
        return this.f_frame
    }
    setFrame_1(l_frame) {
        this.f_frame := l_frame
    }
    getImageComparisonResult_0() {
        return this.f_imageComparisonResult
    }
    setImageComparisonResult_1(l_imageComparisonResult) {
        this.f_imageComparisonResult := l_imageComparisonResult
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(" Frame: ")
        l_stringBuffer.appendlong_1(this.getFrame_0())
        return l_stringBuffer.toString_0()
    }
}


