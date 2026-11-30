; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ScaleProcessor extends ScaleBaseProcessor {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageScaleUtil := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "ScaleProcessor")
            return
        ScaleProcessor.f_instanceC := ScaleProcessor().jinit_ScaleProcessor_0()
    }

    initFields_ScaleProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageScaleUtil := ImageScaleUtil.getInstance_0()
    }

    jinit_ScaleProcessor_0() {
        this.jinit_ScaleBaseProcessor_0()
        this.initFields_ScaleProcessor()
        return this
    }
    static getInstance_0() {
        return ScaleProcessor.f_instanceC
    }
    update_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY) {
        try {
            this.f_imageScaleUtil.scale2_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY)
        } catch Any as jcaughtN72488e {
            jcaughtN72488 := JR.caught(jcaughtN72488e)
            if (JR.instanceOf(jcaughtN72488, "Exception")) {
                l_e := jcaughtN72488
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN72488
            }
        }
    }
}


