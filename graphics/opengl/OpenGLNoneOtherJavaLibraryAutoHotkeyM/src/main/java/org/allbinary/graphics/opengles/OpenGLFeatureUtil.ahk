; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLFeatureUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLFeatureUtil")
            return
        OpenGLFeatureUtil.f_instance := OpenGLFeatureUtil().jinit_OpenGLFeatureUtil_0()
    }

    initFields_OpenGLFeatureUtil() {
    }
    static getInstance_0() {
        return OpenGLFeatureUtil.f_instance
    }
    jinit_OpenGLFeatureUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLFeatureUtil()
        return this
    }
    isAnyThreed_0() {
        return false
    }
}


