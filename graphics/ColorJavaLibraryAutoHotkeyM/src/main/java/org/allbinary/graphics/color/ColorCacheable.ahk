; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class ColorCacheable extends JObject {
    static jinterfaces := " CacheableInterface "
    f_key := JNull
    f_color := JNull

    initFields_ColorCacheable() {
    }
    jinit_ColorCacheable_1(l_key) {
        this.jinit_JObject_0()
        this.initFields_ColorCacheable()
        this.f_key := l_key
        this.f_color := Color().jinit_Color_1((l_key).intValue_0())
        return this
    }
    getKey_0() {
        return this.f_key
    }
    getColor_0() {
        return this.f_color
    }
    setColor_1(l_color) {
        this.f_color := l_color
    }
}


