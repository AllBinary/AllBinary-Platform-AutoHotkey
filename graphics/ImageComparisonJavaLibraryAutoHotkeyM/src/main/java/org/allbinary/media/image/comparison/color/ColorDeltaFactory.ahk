; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.color

class ColorDeltaFactory extends JObject {
    f_logUtil := JNull
    static f_cacheInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorDeltaFactory")
            return
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        l_instance := "ColorDeltaFactory"
        try {
            l_logUtil.putF_3(l_commonStrings.f_START, l_instance, l_STATIC_BLOCK)
            ColorDeltaFactory.f_cacheInterface := CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().f_CACHE, CachePolicyFactory.getInstance_0().f_THIRTY_MINUTES_TEN_THOUSAND_MAX)
            l_logUtil.putF_3(l_commonStrings.f_END, l_instance, l_STATIC_BLOCK)
        } catch Any as jcaughtN68071e {
            jcaughtN68071 := JR.caught(jcaughtN68071e)
            if (JR.instanceOf(jcaughtN68071, "Exception")) {
                l_e := jcaughtN68071
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN68071
            }
        }
    }

    initFields_ColorDeltaFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    
    jinit_ColorDeltaFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ColorDeltaFactory()
        return this
    }
    static getInstance_2(l_rgb1, l_rgb2) {
        l_colorDelta := ColorDeltaFactory.f_cacheInterface.get_1(ColorDelta.getKey_2(l_rgb1, l_rgb2))
        if ((l_colorDelta == JNull)) {
            l_colorDelta := ColorDelta().jinit_ColorDelta_2(l_rgb1, l_rgb2)
        }
        return l_colorDelta
    }
}


