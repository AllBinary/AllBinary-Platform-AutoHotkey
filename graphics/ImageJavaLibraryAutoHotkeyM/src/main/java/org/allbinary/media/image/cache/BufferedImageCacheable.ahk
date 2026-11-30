; Generated Code Do Not Modify
; package org.allbinary.media.image.cache

class BufferedImageCacheable extends JObject {
    static jinterfaces := " CacheableInterface "
    f_key := JNull
    f_bufferedImage := JNull

    initFields_BufferedImageCacheable() {
    }
    jinit_BufferedImageCacheable_1(l_key) {
        this.jinit_JObject_0()
        this.initFields_BufferedImageCacheable()
        this.f_key := l_key
        this.setBufferedImage_1(BufferedImage().jinit_BufferedImage_3(l_key.getWidth_0(), l_key.getHeight_0(), l_key.getType_0()))
        return this
    }
    getKey_0() {
        return this.f_key
    }
    getBufferedImage_0() {
        return this.f_bufferedImage
    }
    setBufferedImage_1(l_bufferedImage) {
        this.f_bufferedImage := l_bufferedImage
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(" ")
        l_stringBuffer.append_1(this.getKey_0().toString_0())
        return l_stringBuffer.toString_0()
    }
}


