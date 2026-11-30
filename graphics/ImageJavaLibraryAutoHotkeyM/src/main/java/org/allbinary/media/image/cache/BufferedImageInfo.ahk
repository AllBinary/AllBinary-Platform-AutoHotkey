; Generated Code Do Not Modify
; package org.allbinary.media.image.cache

class BufferedImageInfo extends JObject {
    f_width := 0
    f_height := 0
    f_type := 0

    initFields_BufferedImageInfo() {
    }
    jinit_BufferedImageInfo_3(l_width, l_height, l_type) {
        this.jinit_JObject_0()
        this.initFields_BufferedImageInfo()
        this.f_width := l_width
        this.f_height := l_height
        this.f_type := l_type
        return this
    }
    getWidth_0() {
        return this.f_width
    }
    setWidth_1(l_width) {
        this.f_width := l_width
    }
    getHeight_0() {
        return this.f_height
    }
    setHeight_1(l_height) {
        this.f_height := l_height
    }
    getType_0() {
        return this.f_type
    }
    setType_1(l_type) {
        this.f_type := l_type
    }
    toString_0() {
        l_commonLabels := CommonLabels.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("BufferedImageInfo -")
        l_stringBuffer.append_1(l_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(this.getWidth_0())
        l_stringBuffer.append_1(l_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.getHeight_0())
        l_stringBuffer.append_1(" Type: ")
        l_stringBuffer.appendint_1(this.getType_0())
        return l_stringBuffer.toString_0()
    }
}


