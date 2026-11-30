; Generated Code Do Not Modify
; package org.allbinary.media.image.io

class IIOImageCacheable extends JObject {
    static jinterfaces := " CacheableInterface "
    f_key := JNull
    f_iioImage := JNull

    initFields_IIOImageCacheable() {
    }
    jinit_IIOImageCacheable_1(l_key) {
        this.jinit_JObject_0()
        this.initFields_IIOImageCacheable()
        this.f_key := l_key
        return this
    }
    getKey_0() {
        return this.f_key
    }
    setBufferedImage_1(l_bufferedImage) {
        this.setIioImage_1(IIOImage().jinit_IIOImage_3(l_bufferedImage, JNull, JNull))
    }
    getIioImage_0() {
        return this.f_iioImage
    }
    setIioImage_1(l_iioImage) {
        this.f_iioImage := l_iioImage
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(" Reusable IIOImage")
        return l_stringBuffer.toString_0()
    }
}


