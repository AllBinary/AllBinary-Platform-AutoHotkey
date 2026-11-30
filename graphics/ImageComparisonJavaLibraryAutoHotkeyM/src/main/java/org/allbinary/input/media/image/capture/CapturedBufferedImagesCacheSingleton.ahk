; Generated Code Do Not Modify
; package org.allbinary.input.media.image.capture

class CapturedBufferedImagesCacheSingleton extends JObject {
    f_logUtil := JNull
    static f_cacheInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "CapturedBufferedImagesCacheSingleton")
            return
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        l_instance := "CapturedBufferedImagesCacheSingleton"
        try {
            l_logUtil.putF_3(l_commonStrings.f_START, l_instance, l_STATIC_BLOCK)
            CapturedBufferedImagesCacheSingleton.f_cacheInterface := CacheInterfaceFactory.getInstance_2((CacheTypeFactory.getInstance_0().f_SET), (CachePolicyFactory.getInstance_0().f_ONE_MINUTE_FIVE_MAX))
            l_logUtil.putF_3(l_commonStrings.f_END, l_instance, l_STATIC_BLOCK)
        } catch Any as jcaughtN68050e {
            jcaughtN68050 := JR.caught(jcaughtN68050e)
            if (JR.instanceOf(jcaughtN68050, "Exception")) {
                l_e := jcaughtN68050
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN68050
            }
        }
    }

    initFields_CapturedBufferedImagesCacheSingleton() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CapturedBufferedImagesCacheSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_CapturedBufferedImagesCacheSingleton()
        return this
    }
    static getInstance_0() {
        return CapturedBufferedImagesCacheSingleton.f_cacheInterface
    }
    
}


