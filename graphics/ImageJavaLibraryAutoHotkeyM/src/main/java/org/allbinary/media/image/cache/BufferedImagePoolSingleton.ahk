; Generated Code Do Not Modify
; package org.allbinary.media.image.cache

class BufferedImagePoolSingleton extends JObject {
    static f_poolInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "BufferedImagePoolSingleton")
            return
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        l_instance := "BufferedImagePoolSingleton"
        try {
            l_logUtil.putF_3(l_commonStrings.f_START, l_instance, l_STATIC_BLOCK)
            BufferedImagePoolSingleton.f_poolInterface := PoolInterfaceFactory.getInstance_3(BufferedImageCacheableFactory().jinit_BufferedImageCacheableFactory_0(), PoolTypeFactory.getInstance_0().f_VECTOR_POOL, CachePolicyFactory.getInstance_0().f_MAX_TIME_THOUSAND_MAX)
            l_logUtil.putF_3(l_commonStrings.f_END, l_instance, l_STATIC_BLOCK)
        } catch Any as jcaughtN67870e {
            jcaughtN67870 := JR.caught(jcaughtN67870e)
            if (JR.instanceOf(jcaughtN67870, "Exception")) {
                l_e := jcaughtN67870
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN67870
            }
        }
    }

    initFields_BufferedImagePoolSingleton() {
    }
    
    jinit_BufferedImagePoolSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_BufferedImagePoolSingleton()
        return this
    }
    static getInstance_0() {
        return BufferedImagePoolSingleton.f_poolInterface
    }
}


