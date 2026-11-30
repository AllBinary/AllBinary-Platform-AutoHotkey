; Generated Code Do Not Modify
; package org.allbinary.media.image.cache

class BufferedImageFrameCacheable extends JObject {
    static jinterfaces := " CacheableInterface "
    f_frame := JNull
    f_bufferedImage := JNull

    initFields_BufferedImageFrameCacheable() {
    }
    jinit_BufferedImageFrameCacheable_2(l_bufferedImage, l_frame) {
        this.jinit_JObject_0()
        this.initFields_BufferedImageFrameCacheable()
        this.f_frame := l_frame
        this.setBufferedImage_1(l_bufferedImage)
        return this
    }
    getKey_0() {
        return this.f_frame
    }
    getBufferedImage_0() {
        return this.f_bufferedImage
    }
    setBufferedImage_1(l_bufferedImage) {
        this.f_bufferedImage := l_bufferedImage
    }
    getFrame_0() {
        return this.f_frame
    }
    setFrame_1(l_frame) {
        this.f_frame := l_frame
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(" Frame: ")
        l_stringBuffer.appendlong_1(this.getFrame_0())
        return l_stringBuffer.toString_0()
    }
}


