; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class ConstrainedMotionRectanglesResultsCacheSingleton extends JObject {
    f_logUtil := JNull
    static f_cacheInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "ConstrainedMotionRectanglesResultsCacheSingleton")
            return
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        l_instance := "MotionRectanglesResultsCacheSingleton"
        try {
            l_logUtil.putF_3(l_commonStrings.f_START, l_instance, l_STATIC_BLOCK)
            ConstrainedMotionRectanglesResultsCacheSingleton.f_cacheInterface := CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().f_CACHE, CachePolicyFactory.getInstance_0().f_ONE_MINUTE_FIVE_MAX)
            l_logUtil.putF_3(l_commonStrings.f_END, l_instance, l_STATIC_BLOCK)
        } catch Any as jcaughtN67913e {
            jcaughtN67913 := JR.caught(jcaughtN67913e)
            if (JR.instanceOf(jcaughtN67913, "Exception")) {
                l_e := jcaughtN67913
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN67913
            }
        }
    }

    initFields_ConstrainedMotionRectanglesResultsCacheSingleton() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    
    jinit_ConstrainedMotionRectanglesResultsCacheSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_ConstrainedMotionRectanglesResultsCacheSingleton()
        return this
    }
    static getInstance_0() {
        return ConstrainedMotionRectanglesResultsCacheSingleton.f_cacheInterface
    }
}


