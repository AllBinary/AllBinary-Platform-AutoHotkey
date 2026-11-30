; Generated Code Do Not Modify
; package org.platform.graphics

class OpenGLImageUtil extends OpenGLImageUtilBase {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLImageUtil")
            return
        OpenGLImageUtil.f_instance := OpenGLImageUtil().jinit_OpenGLImageUtil_0()
    }

    initFields_OpenGLImageUtil() {
    }

    jinit_OpenGLImageUtil_0() {
        this.jinit_OpenGLImageUtilBase_0()
        this.initFields_OpenGLImageUtil()
        return this
    }
    static getInstance_0() {
        return OpenGLImageUtil.f_instance
    }
}


