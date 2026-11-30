; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESImageExclusionUtil extends JObject {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLESImageExclusionUtil")
            return
        OpenGLESImageExclusionUtil.f_instance := OpenGLESImageExclusionUtil().jinit_OpenGLESImageExclusionUtil_0()
    }

    initFields_OpenGLESImageExclusionUtil() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_OpenGLESImageExclusionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLESImageExclusionUtil()
        return this
    }
    static getInstance_0() {
        return OpenGLESImageExclusionUtil.f_instance
    }
    isCustomScaling_1(l_image) {
        return false
    }
}


