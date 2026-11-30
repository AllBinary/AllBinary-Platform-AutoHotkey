; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.pixel

class PixelDeltaFactory extends JObject {
    f_logUtil := JNull
    static f_cacheInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "PixelDeltaFactory")
            return
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        l_instance := "PixelDeltaFactory"
        try {
            l_logUtil.putF_3(l_commonStrings.f_START, l_instance, l_STATIC_BLOCK)
            PixelDeltaFactory.f_cacheInterface := CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().f_CACHE, CachePolicyFactory.getInstance_0().f_THIRTY_MINUTES_TEN_THOUSAND_MAX)
            l_logUtil.putF_3(l_commonStrings.f_END, l_instance, l_STATIC_BLOCK)
        } catch Any as jcaughtN68486e {
            jcaughtN68486 := JR.caught(jcaughtN68486e)
            if (JR.instanceOf(jcaughtN68486, "Exception")) {
                l_e := jcaughtN68486
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN68486
            }
        }
    }

    initFields_PixelDeltaFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    
    jinit_PixelDeltaFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PixelDeltaFactory()
        return this
    }
    static getInstance_4(l_x, l_y, l_rgb1, l_rgb2) {
        l_point := PointFactory.getInstance_0().createXY_2(l_x, l_y)
        l_colorDelta := ColorDeltaFactory.getInstance_2(l_rgb1, l_rgb2)
        l_pixelDelta := PixelDeltaFactory.f_cacheInterface.get_1(PixelDelta.getKey_2(l_point, l_colorDelta))
        if ((l_pixelDelta == JNull)) {
            l_pixelDelta := PixelDelta().jinit_PixelDelta_2(l_point, l_colorDelta)
        }
        return l_pixelDelta
    }
}


