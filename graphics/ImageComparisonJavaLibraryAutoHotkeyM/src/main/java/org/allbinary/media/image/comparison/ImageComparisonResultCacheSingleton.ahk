; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparisonResultCacheSingleton extends JObject {
    f_logUtil := JNull
    static f_cacheInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageComparisonResultCacheSingleton")
            return
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        l_instance := "ImageComparisonCacheSingleton"
        try {
            l_logUtil.putF_3(l_commonStrings.f_START, l_instance, l_STATIC_BLOCK)
            ImageComparisonResultCacheSingleton.f_cacheInterface := CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().f_CACHE, CachePolicyFactory.getInstance_0().f_ONE_MINUTE_FIVE_MAX)
            l_logUtil.putF_3(l_commonStrings.f_END, l_instance, l_STATIC_BLOCK)
        } catch Any as jcaughtN67908e {
            jcaughtN67908 := JR.caught(jcaughtN67908e)
            if (JR.instanceOf(jcaughtN67908, "Exception")) {
                l_e := jcaughtN67908
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN67908
            }
        }
    }

    initFields_ImageComparisonResultCacheSingleton() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    
    jinit_ImageComparisonResultCacheSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_ImageComparisonResultCacheSingleton()
        return this
    }
    static getInstance_0() {
        return ImageComparisonResultCacheSingleton.f_cacheInterface
    }
}


