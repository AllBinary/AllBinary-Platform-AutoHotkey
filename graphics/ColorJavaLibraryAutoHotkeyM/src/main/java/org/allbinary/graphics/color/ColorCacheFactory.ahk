; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class ColorCacheFactory extends JObject {
    static f_cacheInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorCacheFactory")
            return
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        try {
            l_logUtil.putF_3(l_commonStrings.f_START, ColorCacheFactory, l_STATIC_BLOCK)
            ColorCacheFactory.f_cacheInterface := AutomaticCacheInterfaceFactory.getInstance_3(ColorCacheableFactory().jinit_ColorCacheableFactory_0(), CacheTypeFactory.getInstance_0().f_CACHE, CachePolicyFactory.getInstance_0().f_THIRTY_MINUTES_TEN_THOUSAND_MAX)
            l_logUtil.putF_3(l_commonStrings.f_END, ColorCacheFactory, l_STATIC_BLOCK)
        } catch Any as jcaughtN67869e {
            jcaughtN67869 := JR.caught(jcaughtN67869e)
            if (JR.instanceOf(jcaughtN67869, "Exception")) {
                l_e := jcaughtN67869
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, ColorCacheFactory, l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN67869
            }
        }
    }

    initFields_ColorCacheFactory() {
    }
    
    jinit_ColorCacheFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ColorCacheFactory()
        return this
    }
    static getInstance_0() {
        return ColorCacheFactory.f_cacheInterface
    }
}


