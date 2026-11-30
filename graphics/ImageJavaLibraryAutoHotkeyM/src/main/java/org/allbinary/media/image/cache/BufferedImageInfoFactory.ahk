; Generated Code Do Not Modify
; package org.allbinary.media.image.cache

class BufferedImageInfoFactory extends JObject {
    static f_hashMap := JNull

    static __New() {
        if (this.Prototype.__Class != "BufferedImageInfoFactory")
            return
        BufferedImageInfoFactory.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
    }

    initFields_BufferedImageInfoFactory() {
    }
    jinit_BufferedImageInfoFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BufferedImageInfoFactory()
        return this
    }
    static getInstance_3(l_width, l_height, l_type) {
        l_stringbuffer := StringMaker().jinit_StringMaker_0()
        l_stringbuffer.appendint_1(l_width)
        l_stringbuffer.appendint_1(l_height)
        l_stringbuffer.appendint_1(l_type)
        l_key := l_stringbuffer.toString_0()
        l_bufferedImageInfo := BufferedImageInfoFactory.f_hashMap.get_1(l_key)
        if ((l_bufferedImageInfo == JNull)) {
            l_bufferedImageInfo := BufferedImageInfo().jinit_BufferedImageInfo_3(l_width, l_height, l_type)
            BufferedImageInfoFactory.f_hashMap.put_2(l_key, l_bufferedImageInfo)
        }
        return l_bufferedImageInfo
    }
}


